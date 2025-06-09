From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] awscli2: 2.27.8 -> 2.27.31
Date: Mon, 09 Jun 2025 02:14:27 +0000
Message-ID: <415166.patch.7c4245505991@nixpkgs.nixlore.dev>
In-Reply-To: <415166@nixpkgs.nixlore.dev>
References: <415166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415166/commits/7c424550599188de2982ca39dfba13c88c59091c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aws/aws-cli/compare/refs/tags/2.27.8...refs/tags/2.27.31

Changelog: https://github.com/aws/aws-cli/blob/2.27.31/CHANGELOG.rst
---
 pkgs/by-name/aw/awscli2/package.nix | 22 ++++++++--------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/aw/awscli2/package.nix b/pkgs/by-name/aw/awscli2/package.nix
index 068d6790304c..763e992b5594 100644
--- a/pkgs/by-name/aw/awscli2/package.nix
+++ b/pkgs/by-name/aw/awscli2/package.nix
@@ -23,11 +23,11 @@ let
             "test_check_link_response_only" # fails on hydra https://hydra.nixos.org/build/242624087/nixlog/1
           ];
         });
-        python-dateutil = prev.python-dateutil.overridePythonAttrs (prev: {
+        python-dateutil = prev.python-dateutil.overridePythonAttrs (prev: rec {
           version = "2.8.2";
           pyproject = null;
           src = prev.src.override {
-            version = "2.8.2";
+            inherit version;
             hash = "sha256-ASPKzBYnrhnd88J6XeW9Z+5FhvvdZEDZdI+Ku0g9PoY=";
           };
           patches = [
@@ -40,16 +40,16 @@ let
           ];
           postPatch = null;
         });
-        ruamel-yaml = prev.ruamel-yaml.overridePythonAttrs (prev: {
+        ruamel-yaml = prev.ruamel-yaml.overridePythonAttrs (prev: rec {
+          version = "0.17.21";
           src = prev.src.override {
-            version = "0.17.21";
+            inherit version;
             hash = "sha256-i3zml6LyEnUqNcGsQURx3BbEJMlXO+SSa1b/P10jt68=";
           };
         });
         urllib3 = prev.urllib3.overridePythonAttrs (prev: rec {
-          pyproject = true;
           version = "1.26.18";
-          nativeBuildInputs = with final; [
+          build-system = with final; [
             setuptools
           ];
           src = prev.src.override {
@@ -64,21 +64,20 @@ let
 in
 py.pkgs.buildPythonApplication rec {
   pname = "awscli2";
-  version = "2.27.8"; # N.B: if you change this, check if overrides are still up-to-date
+  version = "2.27.31"; # N.B: if you change this, check if overrides are still up-to-date
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-cli";
     tag = version;
-    hash = "sha256-AluBRKB5HKK+8Pb2UooUWqrE48ZNGffkW1z3mLHzVRg=";
+    hash = "sha256-0d7VdlX3xZkw1SVjbKErFhhoC2owI/JfBQOJ/GfIWyg=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail 'flit_core>=3.7.1,<3.9.1' 'flit_core>=3.7.1' \
       --replace-fail 'awscrt==' 'awscrt>=' \
-      --replace-fail 'cryptography>=40.0.0,<43.0.2' 'cryptography>=43.0.0' \
       --replace-fail 'distro>=1.5.0,<1.9.0' 'distro>=1.5.0' \
       --replace-fail 'docutils>=0.10,<0.20' 'docutils>=0.10' \
       --replace-fail 'prompt-toolkit>=3.0.24,<3.0.39' 'prompt-toolkit>=3.0.24' \
@@ -103,19 +102,14 @@ py.pkgs.buildPythonApplication rec {
 
   dependencies = with py.pkgs; [
     awscrt
-    bcdoc
-    botocore
     colorama
-    cryptography
     distro
     docutils
     jmespath
     prompt-toolkit
     python-dateutil
-    pyyaml
     ruamel-yaml
     urllib3
-    zipp
   ];
 
   propagatedBuildInputs = [
