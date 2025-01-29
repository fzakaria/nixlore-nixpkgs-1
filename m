From: "[Assassin]" <ShyAssassin@assassin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] VRCX: init at 2025-01-27T00.10-0ee8137
Date: Wed, 29 Jan 2025 22:10:28 +0000
Message-ID: <377829.patch.b64cdaf39ce6@nixpkgs.nixlore.dev>
In-Reply-To: <377829@nixpkgs.nixlore.dev>
References: <377829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377829/commits/b64cdaf39ce633bec26e39f1f0aded6d85c000e9
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vr/vrcx/package.nix | 45 ++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/vr/vrcx/package.nix

diff --git a/pkgs/by-name/vr/vrcx/package.nix b/pkgs/by-name/vr/vrcx/package.nix
new file mode 100644
index 000000000000..b55772ddc7f9
--- /dev/null
+++ b/pkgs/by-name/vr/vrcx/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchurl,
+  appimageTools,
+  dotnet-runtime,
+}:
+let
+  pname = "vrcx";
+  version = "2025-01-27T00.10-0ee8137";
+  src = fetchurl {
+    url = "https://github.com/Natsumi-sama/VRCX/releases/download/${version}/VRCX_${version}.AppImage";
+    hash = "sha256-kaQOME3jBLr7QJjc7rubNqFu3z+LmiP+UHe2EWYC7ek=";
+  };
+  appimageContents = appimageTools.extract {
+    inherit pname src version;
+  };
+in
+appimageTools.wrapType2 rec {
+  inherit pname version src;
+  extraPkgs = pkgs: [ dotnet-runtime ];
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/vrcx.desktop $out/share/applications/vrcx.desktop
+    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/256x256/apps/vrcx.png \
+      $out/share/icons/hicolor/256x256/apps/vrcx.png
+    substituteInPlace $out/share/applications/vrcx.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
+    # Fix icon path
+    substituteInPlace $out/share/applications/vrcx.desktop \
+      --replace-fail 'Icon=VRCX' "Icon=$out/share/icons/hicolor/256x256/apps/vrcx.png"
+  '';
+
+  meta = {
+    description = "Friendship management tool for VRChat";
+    longDescription = ''
+      VRCX is an assistant/companion application for VRChat that provides information about and helps you accomplish various things
+      related to VRChat in a more convenient fashion than relying on the plain VRChat client (desktop or VR), or website alone.
+    '';
+    license = lib.licenses.mit;
+    homepage = "https://github.com/vrcx-team/VRCX";
+    downloadPage = "https://github.com/vrcx-team/VRCX/releases";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ ShyAssassin ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
