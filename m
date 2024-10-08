From: "Victor B." <contact@itsvic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cider-2: init at 2.5.0
Date: Tue, 08 Oct 2024 23:03:04 +0000
Message-ID: <347363.patch.91821f61e5de@nixpkgs.nixlore.dev>
In-Reply-To: <347363@nixpkgs.nixlore.dev>
References: <347363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347363/commits/91821f61e5de174c0791410e2d29c60350319d30
X-GitHub-Login: itsvic-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cider-2/package.nix | 47 +++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ci/cider-2/package.nix

diff --git a/pkgs/by-name/ci/cider-2/package.nix b/pkgs/by-name/ci/cider-2/package.nix
new file mode 100644
index 000000000000..8cffc3a34ef9
--- /dev/null
+++ b/pkgs/by-name/ci/cider-2/package.nix
@@ -0,0 +1,47 @@
+{
+  appimageTools,
+  lib,
+  requireFile,
+  makeWrapper,
+}:
+
+appimageTools.wrapType2 rec {
+  pname = "cider-2";
+  version = "2.5.0";
+
+  src = requireFile {
+    name = "Cider-linux-appimage-x64.AppImage";
+    url = "https://cidercollective.itch.io/cider";
+    sha256 = "1nm35psq9ddii2c15kb03ifcn43fimvc4yzb4cpm1gqsiz4w21qz";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  extraInstallCommands =
+    let
+      contents = appimageTools.extract {
+        inherit version src;
+        # HACK: this looks for a ${pname}.desktop, where `cider-2.desktop` doesn't exist
+        pname = "cider";
+      };
+    in
+    ''
+      wrapProgram $out/bin/${pname} \
+         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
+         --add-flags "--no-sandbox --disable-gpu-sandbox" # Cider 2 does not start up properly without these from my preliminary testing
+
+      install -m 444 -D ${contents}/cider.desktop $out/share/applications/${pname}.desktop
+      substituteInPlace $out/share/applications/${pname}.desktop \
+        --replace-warn 'Exec=AppRun --no-sandbox' 'Exec=${pname}'
+      cp -r ${contents}/usr/share/icons $out/share
+    '';
+
+  meta = {
+    description = "Powerful music player that allows you listen to your favorite tracks with style";
+    homepage = "https://cider.sh";
+    license = lib.licenses.unfree;
+    mainProgram = "cider-2";
+    maintainers = with lib.maintainers; [ itsvic-dev ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
