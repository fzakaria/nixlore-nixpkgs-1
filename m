From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/25] Avoid top-level `with ...;` in pkgs/tools/admin/awscli2/default.nix
Date: Tue, 26 Mar 2024 19:01:31 +0000
Message-ID: <299278.patch.d8a81cd1f86e@nixpkgs.nixlore.dev>
In-Reply-To: <299278@nixpkgs.nixlore.dev>
References: <299278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299278/commits/d8a81cd1f86e5a81b29d664fdf058ff46a3a8aaf
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/awscli2/default.nix | 35 +++++++++++++++++++++++++---
 1 file changed, 32 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
index 4404fed5b09e..98d30eca66ee 100644
--- a/pkgs/tools/admin/awscli2/default.nix
+++ b/pkgs/tools/admin/awscli2/default.nix
@@ -56,8 +56,37 @@ let
     });
   };
 
+
+  inherit (lib) licenses maintainers optionalString;
+
+  inherit (py.pkgs)
+    awscrt
+    bcdoc
+    bootstrap
+    botocore
+    buildPythonApplication
+    colorama
+    cryptography
+    distro
+    docutils
+    flit-core
+    jmespath
+    jsonschema
+    mock
+    prompt-toolkit
+    pytestCheckHook
+    python-dateutil
+    pyyaml
+    ruamel-yaml
+    setuptools
+    sphinx
+    toml
+    urllib3
+    wheel
+    ;
 in
-with py.pkgs; buildPythonApplication rec {
+
+buildPythonApplication rec {
   pname = "awscli2";
   version = "2.15.32"; # N.B: if you change this, check if overrides are still up-to-date
   pyproject = true;
@@ -119,7 +148,7 @@ with py.pkgs; buildPythonApplication rec {
     installShellCompletion --cmd aws \
       --bash <(echo "complete -C $out/bin/aws_completer aws") \
       --zsh $out/bin/aws_zsh_completer.sh
-  '' + lib.optionalString (!stdenv.hostPlatform.isWindows) ''
+  '' + optionalString (!stdenv.hostPlatform.isWindows) ''
     rm $out/bin/aws.cmd
   '';
 
@@ -161,7 +190,7 @@ with py.pkgs; buildPythonApplication rec {
     };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Unified tool to manage your AWS services";
     homepage = "https://aws.amazon.com/cli/";
     changelog = "https://github.com/aws/aws-cli/blob/${version}/CHANGELOG.rst";
