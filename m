From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] {awscli2, fdroidserver, yamlpath}: use new ruamel-yaml_0_17_21 package
Date: Mon, 30 Jun 2025 18:35:22 +0000
Message-ID: <421313.patch.9953006aac6c@nixpkgs.nixlore.dev>
In-Reply-To: <421313@nixpkgs.nixlore.dev>
References: <421313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421313/commits/9953006aac6cc168cfb01feb267855c4407e0a74
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awscli2/package.nix      | 9 +--------
 pkgs/by-name/fd/fdroidserver/package.nix | 8 +-------
 pkgs/by-name/ya/yamlpath/package.nix     | 6 +-----
 3 files changed, 3 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/aw/awscli2/package.nix b/pkgs/by-name/aw/awscli2/package.nix
index 3dffaa6bd48b..0ee8f93c8698 100644
--- a/pkgs/by-name/aw/awscli2/package.nix
+++ b/pkgs/by-name/aw/awscli2/package.nix
@@ -41,13 +41,6 @@ let
           ];
           postPatch = null;
         });
-        ruamel-yaml = prev.ruamel-yaml.overridePythonAttrs (prev: rec {
-          version = "0.17.21";
-          src = prev.src.override {
-            inherit version;
-            hash = "sha256-i3zml6LyEnUqNcGsQURx3BbEJMlXO+SSa1b/P10jt68=";
-          };
-        });
         urllib3 = prev.urllib3.overridePythonAttrs (prev: rec {
           version = "1.26.18";
           build-system = with final; [
@@ -109,7 +102,7 @@ py.pkgs.buildPythonApplication rec {
     jmespath
     prompt-toolkit
     python-dateutil
-    ruamel-yaml
+    ruamel-yaml_0_17_21
     urllib3
   ];
 
diff --git a/pkgs/by-name/fd/fdroidserver/package.nix b/pkgs/by-name/fd/fdroidserver/package.nix
index 43f628f4ee95..5848e8aa3c24 100644
--- a/pkgs/by-name/fd/fdroidserver/package.nix
+++ b/pkgs/by-name/fd/fdroidserver/package.nix
@@ -75,13 +75,7 @@ python3Packages.buildPythonApplication rec {
     pyyaml
     qrcode
     requests
-    (ruamel-yaml.overrideAttrs (old: {
-      src = fetchPypi {
-        pname = "ruamel.yaml";
-        version = "0.17.21";
-        hash = "sha256-i3zml6LyEnUqNcGsQURx3BbEJMlXO+SSa1b/P10jt68=";
-      };
-    }))
+    ruamel-yaml_0_17_21
     sdkmanager
     yamllint
   ];
diff --git a/pkgs/by-name/ya/yamlpath/package.nix b/pkgs/by-name/ya/yamlpath/package.nix
index 36d46665e8a1..71a607058a00 100644
--- a/pkgs/by-name/ya/yamlpath/package.nix
+++ b/pkgs/by-name/ya/yamlpath/package.nix
@@ -19,7 +19,7 @@ python3.pkgs.buildPythonApplication rec {
 
   propagatedBuildInputs = with python3.pkgs; [
     python-dateutil
-    ruamel-yaml
+    ruamel-yaml_0_17_21
   ];
 
   nativeCheckInputs = with python3.pkgs; [
@@ -47,9 +47,5 @@ python3.pkgs.buildPythonApplication rec {
     '';
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [ Flakebi ];
-
-    # No support for ruamel.yaml > 0.17.21
-    # https://github.com/wwkimball/yamlpath/issues/217
-    broken = true;
   };
 }
