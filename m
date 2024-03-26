From: "binarycat" <binarycat@envs.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: fix various metadata urls
Date: Tue, 26 Mar 2024 20:16:12 +0000
Message-ID: <299293.patch.915b968b3369@nixpkgs.nixlore.dev>
In-Reply-To: <299293@nixpkgs.nixlore.dev>
References: <299293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299293/commits/915b968b3369303d94251f94c23f25e9e5315e0c
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcp-scanner/package.nix               | 2 +-
 pkgs/by-name/py/pyp/package.nix                       | 2 +-
 pkgs/data/fonts/sarabun/default.nix                   | 2 +-
 pkgs/development/libraries/yajl/default.nix           | 2 +-
 pkgs/development/python-modules/ufmt/default.nix      | 2 +-
 pkgs/development/python-modules/usort/default.nix     | 2 +-
 pkgs/development/tools/build-managers/bam/default.nix | 2 +-
 pkgs/development/tools/fdroidserver/default.nix       | 2 +-
 pkgs/tools/admin/awscli/default.nix                   | 2 +-
 pkgs/tools/security/ec2stepshell/default.nix          | 7 +++++--
 10 files changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/gc/gcp-scanner/package.nix b/pkgs/by-name/gc/gcp-scanner/package.nix
index fcd6a3e61438..f315cd6bef1a 100644
--- a/pkgs/by-name/gc/gcp-scanner/package.nix
+++ b/pkgs/by-name/gc/gcp-scanner/package.nix
@@ -49,7 +49,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = with lib; {
     description = "A comprehensive scanner for Google Cloud";
     homepage = "https://github.com/google/gcp_scanner";
-    changelog = "https://github.com/google/gcp_scanner/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/google/gcp_scanner/blob/v${version}/CHANGELOG.md";
     license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
     mainProgram = "gcp-scanner";
diff --git a/pkgs/by-name/py/pyp/package.nix b/pkgs/by-name/py/pyp/package.nix
index 08f3fdc63d49..be1f699cb008 100644
--- a/pkgs/by-name/py/pyp/package.nix
+++ b/pkgs/by-name/py/pyp/package.nix
@@ -50,7 +50,7 @@ let
     meta = {
       homepage = "https://github.com/hauntsaninja/pyp";
       description = "Easily run Python at the shell";
-      changelog = "https://github.com/hauntsaninja/pyp/blob/${finalAttrs.version}/CHANGELOG.md";
+      changelog = "https://github.com/hauntsaninja/pyp/blob/v${finalAttrs.version}/CHANGELOG.md";
       license = with lib.licenses; [ mit ];
       mainProgram = "pyp";
       maintainers = with lib.maintainers; [ rmcgibbo AndersonTorres ];
diff --git a/pkgs/data/fonts/sarabun/default.nix b/pkgs/data/fonts/sarabun/default.nix
index 42bc349effe2..631bf3106ccb 100644
--- a/pkgs/data/fonts/sarabun/default.nix
+++ b/pkgs/data/fonts/sarabun/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-    homepage = "https://cadsondemak.github.io/${pname}/";
+    homepage = "https://cadsondemak.github.io/Sarabun/";
     description = "A slightly-condensed looped Thai and sans serif Latin typeface for communications";
     longDescription = ''
       The most popular typeface from the 13 fonts from SIPA Thailand’s National
diff --git a/pkgs/development/libraries/yajl/default.nix b/pkgs/development/libraries/yajl/default.nix
index 83aedce31ff8..ec877ec7ecdc 100644
--- a/pkgs/development/libraries/yajl/default.nix
+++ b/pkgs/development/libraries/yajl/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
       YAJL is a small event-driven (SAX-style) JSON parser written in ANSI
       C, and a small validating JSON generator.
     '';
-    homepage = "http://lloyd.github.com/yajl/";
+    homepage = "https://lloyd.github.io/yajl/";
     license = lib.licenses.isc;
     pkgConfigModules = [ "yajl" ];
     platforms = with lib.platforms; linux ++ darwin;
diff --git a/pkgs/development/python-modules/ufmt/default.nix b/pkgs/development/python-modules/ufmt/default.nix
index cc510c0fa76f..a176142aa354 100644
--- a/pkgs/development/python-modules/ufmt/default.nix
+++ b/pkgs/development/python-modules/ufmt/default.nix
@@ -54,7 +54,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Safe, atomic formatting with black and usort";
     homepage = "https://github.com/omnilib/ufmt";
-    changelog = "https://github.com/omnilib/ufmt/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/omnilib/ufmt/blob/${src.rev}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/usort/default.nix b/pkgs/development/python-modules/usort/default.nix
index 2bea93e08275..c3e7ea111fa6 100644
--- a/pkgs/development/python-modules/usort/default.nix
+++ b/pkgs/development/python-modules/usort/default.nix
@@ -56,7 +56,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Safe, minimal import sorting for Python projects";
     homepage = "https://github.com/facebook/usort";
-    changelog = "https://github.com/facebook/usort/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/facebook/usort/blob/v${version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
diff --git a/pkgs/development/tools/build-managers/bam/default.nix b/pkgs/development/tools/build-managers/bam/default.nix
index 556725cca6c4..4c3d28b8f2d4 100644
--- a/pkgs/development/tools/build-managers/bam/default.nix
+++ b/pkgs/development/tools/build-managers/bam/default.nix
@@ -34,6 +34,6 @@ stdenv.mkDerivation rec {
     ];
     platforms = platforms.linux;
     license = licenses.zlib;
-    downloadPage = "http://matricks.github.com/bam/";
+    downloadPage = "http://matricks.github.io/bam/";
   };
 }
diff --git a/pkgs/development/tools/fdroidserver/default.nix b/pkgs/development/tools/fdroidserver/default.nix
index 88fc8f6e4f0b..a3b27adab6c3 100644
--- a/pkgs/development/tools/fdroidserver/default.nix
+++ b/pkgs/development/tools/fdroidserver/default.nix
@@ -108,7 +108,7 @@ buildPythonApplication rec {
 
   meta = with lib; {
     homepage = "https://github.com/f-droid/fdroidserver";
-    changelog = "https://github.com/f-droid/fdroidserver/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/f-droid/fdroidserver/blob/${src.rev}/CHANGELOG.md";
     description = "Server and tools for F-Droid, the Free Software repository system for Android";
     license = licenses.agpl3Plus;
     maintainers = with maintainers; [ linsui jugendhacker ];
diff --git a/pkgs/tools/admin/awscli/default.nix b/pkgs/tools/admin/awscli/default.nix
index 94b4f8ff82d8..2f85f8eecab7 100644
--- a/pkgs/tools/admin/awscli/default.nix
+++ b/pkgs/tools/admin/awscli/default.nix
@@ -65,7 +65,7 @@ python3.pkgs.buildPythonApplication rec {
 
   meta = with lib; {
     homepage = "https://aws.amazon.com/cli/";
-    changelog = "https://github.com/aws/aws-cli/blob/${version}/CHANGELOG.rst";
+    changelog = "https://github.com/aws/aws-cli/blob/v${version}/CHANGELOG.rst";
     description = "Unified tool to manage your AWS services";
     license = licenses.asl20;
     mainProgram = "aws";
diff --git a/pkgs/tools/security/ec2stepshell/default.nix b/pkgs/tools/security/ec2stepshell/default.nix
index ff6ee22b08eb..83f85910c67a 100644
--- a/pkgs/tools/security/ec2stepshell/default.nix
+++ b/pkgs/tools/security/ec2stepshell/default.nix
@@ -3,6 +3,9 @@
 , fetchFromGitHub
 }:
 
+let
+  rev = "ab1298fa7f2650de711e86e870a693dcce0e1935";
+in
 python3.pkgs.buildPythonApplication rec {
   pname = "ec2stepshell";
   version = "unstable-2023-04-07";
@@ -11,7 +14,7 @@ python3.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "saw-your-packet";
     repo = "EC2StepShell";
-    rev = "ab1298fa7f2650de711e86e870a693dcce0e1935";
+    inherit rev;
     hash = "sha256-zy33CgGwa2pBYouqaJ1LM6uRIh3Q1uxi2zNXpDNPsuQ=";
   };
 
@@ -39,7 +42,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = with lib; {
     description = "AWS post-exploitation tool";
     homepage = "https://github.com/saw-your-packet/EC2StepShell";
-    changelog = "https://github.com/saw-your-packet/EC2StepShell/blob/${version}/CHANGELOG.txt";
+    changelog = "https://github.com/saw-your-packet/EC2StepShell/blob/${rev}/CHANGELOG.txt";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
