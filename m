From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnf5: 5.2.6.2 -> 5.2.7.0
Date: Wed, 13 Nov 2024 13:08:24 +0000
Message-ID: <355666.patch.e6d544a46ee0@nixpkgs.nixlore.dev>
In-Reply-To: <355666@nixpkgs.nixlore.dev>
References: <355666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355666/commits/e6d544a46ee03cb5c63494869e15fce6135d1906
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/dn/dnf5/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/dn/dnf5/package.nix b/pkgs/by-name/dn/dnf5/package.nix
index 3d9398e5a58f..f90845a56872 100644
--- a/pkgs/by-name/dn/dnf5/package.nix
+++ b/pkgs/by-name/dn/dnf5/package.nix
@@ -32,7 +32,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dnf5";
-  version = "5.2.6.2";
+  version = "5.2.7.0";
 
   outputs = [
     "out"
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rpm-software-management";
     repo = "dnf5";
     rev = finalAttrs.version;
-    hash = "sha256-V/8vVKgQphWiCfdIlBMPHaJiOSIYUIEeYdt9Rm+8rCY=";
+    hash = "sha256-gKPC8nrEoayOGGrO+pk164w1xRuhrx74JcxJ1JDhOug=";
   };
 
   nativeBuildInputs =
@@ -102,13 +102,14 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   prePatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "/usr/lib/systemd/system" "$out/lib/systemd/system"
     substituteInPlace dnf5daemon-server/dbus/CMakeLists.txt \
-      --replace '/etc' "$out/etc" \
-      --replace '/usr' "$out"
+      --replace-fail "/usr" "$out"
     substituteInPlace dnf5daemon-server/polkit/CMakeLists.txt \
-      --replace '/usr' "$out"
+      --replace-fail "/usr" "$out"
     substituteInPlace dnf5/CMakeLists.txt \
-      --replace '/etc/bash_completion.d' "$out/etc/bash_completion.d"
+      --replace-fail "/etc/bash_completion.d" "$out/etc/bash_completion.d"
   '';
 
   dontFixCmake = true;
