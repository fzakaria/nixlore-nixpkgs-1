From: "Nicodemus Paradiso" <nicodemus26@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Relax pillow req
Date: Wed, 21 May 2025 21:58:38 +0000
Message-ID: <409562.patch.d962f3bf43ad@nixpkgs.nixlore.dev>
In-Reply-To: <409562@nixpkgs.nixlore.dev>
References: <409562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409562/commits/d962f3bf43ad06c74e761ebe9e411f95001be0ad
X-GitHub-Login: nicodemus26
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niimprint/package.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ni/niimprint/package.nix b/pkgs/by-name/ni/niimprint/package.nix
index 71cfa153ce9d..dbfb78661a66 100644
--- a/pkgs/by-name/ni/niimprint/package.nix
+++ b/pkgs/by-name/ni/niimprint/package.nix
@@ -10,12 +10,18 @@ python3.pkgs.buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "AndBondStyle";
     repo = "niimprint";
-    rev = "be39f68c16a5a7dc1b09bb173700d0ee1ec9cb66";
-    hash = "sha256-+YISYchdqeVKrQ0h2cj5Jy2ezMjnQcWCCYm5f95H9dI=";
+    rev = "be39f68c16a5a7dc1b09bb173700d0ee1ec9cb66"; # Or a specific commit hash
+    hash = "sha256-+YISYchdqeVKrQ0h2cj5Jy2ezMjnQcWCCYm5f95H9dI="; # Needs to be updated
   };
 
   format = "pyproject";
 
+  # Relax Pillow version constraint to work with newer versions
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'pillow = "^10.1.0"' 'pillow = ">=10.1.0"'
+  '';
+
   nativeBuildInputs = with python3.pkgs; [
     poetry-core
   ];
@@ -25,7 +31,7 @@ python3.pkgs.buildPythonPackage rec {
     pyserial
     click
   ];
-  
+
   # Disable tests as the package doesn't have any
   doCheck = false;
 
@@ -37,10 +43,9 @@ python3.pkgs.buildPythonPackage rec {
   '';
 
   meta = with lib; {
-    description = "A command line tool to print to Niimbot label printers";
+    description = "Command line tool to print to Niimbot label printers";
     homepage = "https://github.com/AndBondStyle/niimprint";
-    license = licenses.mit; # Repository appears to use MIT license
-    maintainers = with maintainers; [ nicodemus26 ];
-    platforms = platforms.all;
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
   };
 }
