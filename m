From: "marius david" <marius@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spidermonkey_91: Fix compilation by setting the python version
Date: Sun, 21 Jul 2024 11:44:00 +0000
Message-ID: <328889.patch.1a640666b68e@nixpkgs.nixlore.dev>
In-Reply-To: <328889@nixpkgs.nixlore.dev>
References: <328889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328889/commits/1a640666b68e356974aca201661e72bda7bae50b
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/spidermonkey/common.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index 46af4ec26bbe..49f8480abfb4 100644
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
@@ -31,6 +32,11 @@
 , libiconv
 }:
 
+let
+  pythonToUse = if lib.versionOlder version "91" then python39
+    else if lib.versionOlder version "102" then python311
+    else python3;
+in
 stdenv.mkDerivation (finalAttrs: rec {
   pname = "spidermonkey";
   inherit version;
@@ -79,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: rec {
     perl
     pkg-config
     # 78 requires python up to 3.9
-    (if lib.versionOlder version "91" then python39 else python3)
+    pythonToUse
     rustc
     rustc.llvmPackages.llvm # for llvm-objdump
     which
@@ -155,7 +161,7 @@ stdenv.mkDerivation (finalAttrs: rec {
     export CXXFLAGS="-fpermissive"
   '' + ''
     export LIBXUL_DIST=$out
-    export PYTHON="${buildPackages.python3.interpreter}"
+    export PYTHON="${pythonToUse.interpreter}"
   '' + lib.optionalString (lib.versionAtLeast version "91") ''
     export M4=m4
     export AWK=awk
