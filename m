From: =?utf-8?q?Robert_Sch=C3=BCtz?= <github@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] Revert "libdeltachat: also install interactive repl"
Date: Mon, 13 Nov 2023 19:25:53 +0000
Message-ID: <267276.patch.4e530c29c8b8@nixpkgs.nixlore.dev>
In-Reply-To: <267276@nixpkgs.nixlore.dev>
References: <267276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267276/commits/4e530c29c8b860ddff42df8800279870d9ae93be
X-GitHub-Login: zilti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 5016616e6bdc347af514110c877cf3635c0020c6.
---
 pkgs/development/libraries/libdeltachat/default.nix | 13 -------------
 .../python-modules/deltachat/default.nix            |  7 ++-----
 2 files changed, 2 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/libraries/libdeltachat/default.nix b/pkgs/development/libraries/libdeltachat/default.nix
index d66fa031e2e0..8d110da2b2f2 100644
--- a/pkgs/development/libraries/libdeltachat/default.nix
+++ b/pkgs/development/libraries/libdeltachat/default.nix
@@ -1,5 +1,4 @@
 { lib
-, rust
 , stdenv
 , fetchFromGitHub
 , cargo
@@ -43,18 +42,6 @@ stdenv.mkDerivation rec {
     };
   };
 
-  outputs = [ "bin" "out" ];
-
-  preBuild = ''
-    cargo build \
-      --target ${rust.envVars.rustHostPlatformSpec} \
-      --release \
-      -p deltachat-repl \
-      --frozen \
-      -j $NIX_BUILD_CORES \
-      -Z unstable-options --out-dir $bin/bin/
-  '';
-
   nativeBuildInputs = [
     cmake
     perl
diff --git a/pkgs/development/python-modules/deltachat/default.nix b/pkgs/development/python-modules/deltachat/default.nix
index 6e31227e6b33..034be82d7e39 100644
--- a/pkgs/development/python-modules/deltachat/default.nix
+++ b/pkgs/development/python-modules/deltachat/default.nix
@@ -56,11 +56,8 @@ buildPythonPackage rec {
     "deltachat.message"
   ];
 
-  meta = {
+  meta = libdeltachat.meta // {
     description = "Python bindings for the Delta Chat Core library";
     homepage = "https://github.com/deltachat/deltachat-core-rust/tree/master/python";
-    license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ dotlambda srapenne ];
-    platforms = lib.platforms.unix;
-};
+  };
 }
