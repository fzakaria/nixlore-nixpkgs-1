From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildbot-plugins.gitea: init at 1.7.2
Date: Mon, 16 Oct 2023 17:14:33 +0000
Message-ID: <261453.patch.e07dfc3ad1ed@nixpkgs.nixlore.dev>
In-Reply-To: <261453@nixpkgs.nixlore.dev>
References: <261453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261453/commits/e07dfc3ad1ed831bf3d1a71b00d0a19ae730db02
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../buildbot/default.nix                      |  2 +-
 .../buildbot/plugins.nix                      | 24 ++++++++++++++++++-
 2 files changed, 24 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/buildbot/default.nix b/pkgs/development/tools/continuous-integration/buildbot/default.nix
index 71dfe3ef51aa..0241aa594ff2 100644
--- a/pkgs/development/tools/continuous-integration/buildbot/default.nix
+++ b/pkgs/development/tools/continuous-integration/buildbot/default.nix
@@ -35,7 +35,7 @@ let
     inherit buildbot-pkg buildbot-worker buildbot-plugins;
   };
   buildbot-plugins = recurseIntoAttrs (callPackage ./plugins.nix {
-    inherit buildbot-pkg;
+    inherit buildbot buildbot-pkg;
   });
 in
 {
diff --git a/pkgs/development/tools/continuous-integration/buildbot/plugins.nix b/pkgs/development/tools/continuous-integration/buildbot/plugins.nix
index 429c19ecfcee..32d51768cb74 100644
--- a/pkgs/development/tools/continuous-integration/buildbot/plugins.nix
+++ b/pkgs/development/tools/continuous-integration/buildbot/plugins.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, fetchurl, callPackage, mock, cairosvg, klein, jinja2, buildbot-pkg, unzip, zip }:
+{ lib, buildPythonPackage, fetchPypi, fetchurl, callPackage, mock, cairosvg, klein, jinja2, requests, buildbot, buildbot-pkg, unzip, zip }:
 {
   # this is exposed for potential plugins to use and for nix-update
   inherit buildbot-pkg;
@@ -176,4 +176,26 @@
     };
   };
 
+  gitea = buildPythonPackage rec {
+    pname = "buildbot-gitea";
+    version = "1.7.2";
+
+    src = fetchPypi {
+      inherit pname version;
+      hash = "sha256-zfHq7xmvKKVl+OuEXvsQg2T23gJGbGl3rKeTkc/oFG0=";
+    };
+
+    buildInputs = [ buildbot-pkg ];
+    propgagatedBuildInputs = [ requests ];
+    checkInputs = [ buildbot requests ];
+
+    meta = with lib; {
+      homepage = "https://github.com/lab132/buildbot-gitea";
+      description = "Buildbot Gitea Plugin";
+      maintainers = with maintainers; [ phaer ];
+      license = licenses.mit;
+    };
+  };
+
+
 }
