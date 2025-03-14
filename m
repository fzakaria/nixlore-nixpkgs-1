From: "Vlad Petrov" <oss@ejiek.id>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] kirsch: init at v0.3.4
Date: Fri, 14 Mar 2025 16:42:28 +0000
Message-ID: <389868.patch.18d5991d7537@nixpkgs.nixlore.dev>
In-Reply-To: <389868@nixpkgs.nixlore.dev>
References: <389868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389868/commits/18d5991d75375c6f053eb64408dbe45f1267afbb
X-GitHub-Login: ejiektpobehuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kirsch/package.nix | 42 ++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ki/kirsch/package.nix

diff --git a/pkgs/by-name/ki/kirsch/package.nix b/pkgs/by-name/ki/kirsch/package.nix
new file mode 100644
index 000000000000..36d7463f40a9
--- /dev/null
+++ b/pkgs/by-name/ki/kirsch/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  xorg,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "kirsch";
+  version = "0.3.4";
+
+  src = fetchzip {
+    url = "https://github.com/molarmanful/kirsch/releases/download/v${finalAttrs.version}/kirsch-release_v${finalAttrs.version}.zip";
+    hash = "sha256-9B5YJLAZRPs+IuIjUwSG96pbeHL/aWnKUgCeWxVp8j8=";
+  };
+
+  nativeBuildInputs = [ xorg.mkfontscale ];
+
+  installPhase = ''
+    runHook preInstall
+
+    misc="$out/share/fonts/misc"
+    install -D -m 644 *.{bdf,otb,pcf} -t "$misc"
+    install -D -m 644 *.ttf -t "$out/share/fonts/truetype"
+
+    # create fonts.dir so NixOS xorg module adds to fp
+    mkfontdir "$misc"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Versatile bitmap font with an organic flair";
+    homepage = "https://github.com/molarmanful/kirsch";
+    changelog = "https://github.com/molarmanful/kirsch/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      ejiektpobehuk
+    ];
+  };
+})
