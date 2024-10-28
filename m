From: "Conroy Cheers" <conroy@dromeda.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] ray: add support for aarch64
Date: Mon, 28 Oct 2024 03:32:00 +0000
Message-ID: <351805.patch.b739f2301b8e@nixpkgs.nixlore.dev>
In-Reply-To: <351805@nixpkgs.nixlore.dev>
References: <351805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351805/commits/b739f2301b8ed12d0300e66715ef20bab868517b
X-GitHub-Login: conroy-cheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ray/binary-hashes.nix      | 27 ++++++++++++++-----
 .../python-modules/ray/default.nix            |  8 +++---
 2 files changed, 25 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/ray/binary-hashes.nix b/pkgs/development/python-modules/ray/binary-hashes.nix
index bab6c0695e54..612648f5601c 100644
--- a/pkgs/development/python-modules/ray/binary-hashes.nix
+++ b/pkgs/development/python-modules/ray/binary-hashes.nix
@@ -1,11 +1,26 @@
 {
-  cp310 = {
-    hash = "sha256-On1vcVm85BF7/o+cPQtl/yclf+LdjXN9rQ84aWZkQNo=";
+  "cp310-x86_64-linux" = {
+    platform = "manylinux2014_x86_64";
+    hash = "sha256-KZMkQeaKt9rTWydsdjZwv0Lr9yHN3E9N6CAL2SrAXFg=";
   };
-  cp311 = {
-    hash = "sha256-7OgCzzocECtT9juLyQ2UeXHEs4feryM8Ik7Y7zSh88s=";
+  "cp311-x86_64-linux" = {
+    platform = "manylinux2014_x86_64";
+    hash = "sha256-tCAnnKFPAswn/Fkv8fKNqaoIuWIxa/Zd3zcNuHcILpE=";
   };
-  cp312 = {
-    hash = "sha256-B1B9L5lh6NU5DA62Bt8kkhbvWvsf+BhVgfPpIEHWYpM=";
+  "cp312-x86_64-linux" = {
+    platform = "manylinux2014_x86_64";
+    hash = "sha256-AmjHvC6Ltu+buJaSmd61hXv2cr/LWdqV23SVqKUC+Lo=";
+  };
+  "cp310-aarch64-linux" = {
+    platform = "manylinux2014_aarch64";
+    hash = "sha256-ruf/GJ/VJTDQILE8Xn5tpV5lRWGTo0nTljWnKYHlIds=";
+  };
+  "cp311-aarch64-linux" = {
+    platform = "manylinux2014_aarch64";
+    hash = "sha256-YCmOGZ2ZONO+dBjgZFquMS8Sg+MRI5kQU9NtD/Hk7EM=";
+  };
+  "cp312-aarch64-linux" = {
+    platform = "manylinux2014_aarch64";
+    hash = "sha256-dc2aH28zKsANdxVLJL049LRqTmAM0CokQOabkYJztHU=";
   };
 }
diff --git a/pkgs/development/python-modules/ray/default.nix b/pkgs/development/python-modules/ray/default.nix
index 41bfd53c9bf0..55b214ad1549 100644
--- a/pkgs/development/python-modules/ray/default.nix
+++ b/pkgs/development/python-modules/ray/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   pythonOlder,
   pythonAtLeast,
@@ -67,7 +68,7 @@ buildPythonPackage rec {
   src =
     let
       pyShortVersion = "cp${builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion}";
-      binary-hash = (import ./binary-hashes.nix)."${pyShortVersion}" or { };
+      platform-binary-hash = (import ./binary-hashes.nix)."${pyShortVersion}-${stdenv.hostPlatform.system}" or { };
     in
     fetchPypi (
       {
@@ -75,9 +76,8 @@ buildPythonPackage rec {
         dist = pyShortVersion;
         python = pyShortVersion;
         abi = pyShortVersion;
-        platform = "manylinux2014_x86_64";
       }
-      // binary-hash
+      // platform-binary-hash
     );
 
   nativeBuildInputs = [
@@ -163,6 +163,6 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ billhuang ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
   };
 }
