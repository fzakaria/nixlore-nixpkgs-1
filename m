From: "lyranico" <lyranico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] falkor: 0.0.92 -> 0.1.0
Date: Sun, 02 Feb 2025 15:51:20 +0000
Message-ID: <378860.patch.a1e93e7af90f@nixpkgs.nixlore.dev>
In-Reply-To: <378860@nixpkgs.nixlore.dev>
References: <378860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378860/commits/a1e93e7af90f60afe81b020b717dd8b6fc872922
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/falkor/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fa/falkor/package.nix b/pkgs/by-name/fa/falkor/package.nix
index 86f94d287f5f..3bcf0da92424 100644
--- a/pkgs/by-name/fa/falkor/package.nix
+++ b/pkgs/by-name/fa/falkor/package.nix
@@ -10,11 +10,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "falkor";
-  version = "0.0.92";
+  version = "0.1.0";
 
   src = fetchurl {
-    url = "https://github.com/Team-Falkor/falkor/releases/download/v${finalAttrs.version}/falkor.deb";
-    hash = "sha256-yDpYu2ehrRQuD29jcyTQla2R2IT1zfBDeWDDRnmqc8Y=";
+    url = "https://github.com/Team-Falkor/falkor/releases/download/v0.1.0-alpha/Falkor.deb";
+    hash = "sha256-L1EBJ49+g7n6NtKs1BTBD30glL/K0SerL/k5Dl2SgqM=";
   };
 
   nativeBuildInputs = [
@@ -28,8 +28,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     mkdir -p $out/bin
     mv usr/share $out/share
     mkdir -p $out/share/falkor
-    sed -i "s|Exec=.*|Exec=falkor|" $out/share/applications/*.desktop
-    mv opt/falkor/{resources,resources.pak,locales} $out/share/falkor
+    substituteInPlace $out/share/applications/falkor.desktop \
+      --replace-fail "/opt/Falkor/" ""
+    mv opt/Falkor/{resources,resources.pak,locales} $out/share/falkor
 
     makeWrapper ${lib.getExe electron} $out/bin/falkor \
       --argv0 "falkor" \
