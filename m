From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spidermonkey_{91,102}: fix build
Date: Tue, 30 Jul 2024 16:47:56 +0000
Message-ID: <331123.patch.2fbc05e81b1d@nixpkgs.nixlore.dev>
In-Reply-To: <331123@nixpkgs.nixlore.dev>
References: <331123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331123/commits/2fbc05e81b1d792f7bc2d003e7cb1f02bc611909
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fix previous patch to a more "stable" url
- use python311 for 91 and 102
---
 .../interpreters/spidermonkey/common.nix           | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index 46af4ec26bbe..8ce6cce575c9 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -14,6 +14,7 @@
 , pkg-config
 , python3
 , python39
+, python311
 , rustc
 , which
 , zip
@@ -68,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: rec {
   ] ++ lib.optionals (lib.versionAtLeast version "91" && lib.versionOlder version "102") [
     # Fix 91 compatibility with python311
     (fetchpatch {
-      url = "https://src.fedoraproject.org/rpms/mozjs91/raw/rawhide/f/0001-Python-Build-Use-r-instead-of-rU-file-read-modes.patch";
+      url = "https://src.fedoraproject.org/rpms/mozjs91/raw/e3729167646775e60a3d8c602c0412e04f206baf/f/0001-Python-Build-Use-r-instead-of-rU-file-read-modes.patch";
       hash = "sha256-WgDIBidB9XNQ/+HacK7jxWnjOF8PEUt5eB0+Aubtl48=";
     })
   ];
@@ -79,7 +80,16 @@ stdenv.mkDerivation (finalAttrs: rec {
     perl
     pkg-config
     # 78 requires python up to 3.9
-    (if lib.versionOlder version "91" then python39 else python3)
+    # 91 does not build with python 3.12: ModuleNotFoundError: No module named 'six.moves'
+    # 102 does not build with python 3.12: ModuleNotFoundError: No module named 'distutils'
+    (
+      if lib.versionOlder version "91" then
+        python39
+      else if lib.versionOlder version "115" then
+        python311
+      else
+        python3
+    )
     rustc
     rustc.llvmPackages.llvm # for llvm-objdump
     which
