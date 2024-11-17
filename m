From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] isl: use updateAutotoolsGnuConfigScriptsHook to fix build on FreeBSD native
Date: Sun, 17 Nov 2024 17:00:09 +0000
Message-ID: <356763.patch.59c5439ea8f1@nixpkgs.nixlore.dev>
In-Reply-To: <356763@nixpkgs.nixlore.dev>
References: <356763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356763/commits/59c5439ea8f18a2c6fe37de3932e09d00af380ee
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/isl/generic.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/isl/generic.nix b/pkgs/development/libraries/isl/generic.nix
index 8974839dca26..e8612a916532 100644
--- a/pkgs/development/libraries/isl/generic.nix
+++ b/pkgs/development/libraries/isl/generic.nix
@@ -11,6 +11,7 @@
 , gmp
 , autoreconfHook
 , buildPackages
+, updateAutotoolsGnuConfigScriptsHook
 }:
 
 stdenv.mkDerivation {
@@ -25,7 +26,12 @@ stdenv.mkDerivation {
 
   strictDeps = true;
   depsBuildBuild = lib.optionals (lib.versionAtLeast version "0.24") [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = lib.optionals (stdenv.hostPlatform.isRiscV && lib.versionOlder version "0.24") [ autoreconfHook ];
+  nativeBuildInputs = lib.optionals (stdenv.hostPlatform.isRiscV && lib.versionOlder version "0.24") [
+    autoreconfHook
+  ] ++ [
+    # needed until config scripts are updated to not use /usr/bin/uname on FreeBSD native
+    updateAutotoolsGnuConfigScriptsHook
+  ];
   buildInputs = [ gmp ];
 
   inherit configureFlags;
