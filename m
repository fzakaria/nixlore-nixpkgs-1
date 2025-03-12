From: "Evy Garden" <evysgarden@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delugia-code: init at v2404.23
Date: Wed, 12 Mar 2025 20:21:12 +0000
Message-ID: <389348.patch.226872e2a4f8@nixpkgs.nixlore.dev>
In-Reply-To: <389348@nixpkgs.nixlore.dev>
References: <389348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389348/commits/226872e2a4f824acb008cddba12f907b41f92a22
X-GitHub-Login: evysgarden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use proper ttf path
---
 pkgs/by-name/de/delugia-code/package.nix | 27 ++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/de/delugia-code/package.nix

diff --git a/pkgs/by-name/de/delugia-code/package.nix b/pkgs/by-name/de/delugia-code/package.nix
new file mode 100644
index 000000000000..48c159e19bae
--- /dev/null
+++ b/pkgs/by-name/de/delugia-code/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "delugia-code";
+  version = "2404.23";
+  src = fetchzip {
+    url = "https://github.com/adam7/delugia-code/releases/download/v${finalAttrs.version}/delugia-complete.zip";
+    hash = "sha256-Zth2D0Cp6T8Ri+HK9c5JEKYF9OiwHS3EqKiulaKMMio=";
+  };
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/fonts/truetype
+    cp *.ttf $out/share/fonts/truetype
+    runHook postInstall
+  '';
+  meta = {
+    description = "Cascadia Code with Nerd Fonts";
+    homepage = "https://github.com/adam7/delugia-code";
+    changelog = "https://github.com/adam7/delugia-code/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.evythedemon ];
+    platforms = lib.platforms.all;
+  };
+})
