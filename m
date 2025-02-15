From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] falkor: 0.0.92 -> 0.1.0
Date: Sat, 15 Feb 2025 01:32:01 +0000
Message-ID: <382187.patch.b4884bcab139@nixpkgs.nixlore.dev>
In-Reply-To: <382187@nixpkgs.nixlore.dev>
References: <382187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382187/commits/b4884bcab139c4f59348e6096bd0cf29d6c75d5c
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
