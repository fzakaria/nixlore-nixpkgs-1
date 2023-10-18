From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.flask-mongoengine: 1.0.0 -> unstable-2023-10-17
Date: Wed, 18 Oct 2023 12:29:57 +0000
Message-ID: <261821.patch.3dd757103c34@nixpkgs.nixlore.dev>
In-Reply-To: <261821@nixpkgs.nixlore.dev>
References: <261821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261821/commits/3dd757103c348645baf59af2f150dceaacfee06a
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 .../python-modules/flask-mongoengine/default.nix       | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/flask-mongoengine/default.nix b/pkgs/development/python-modules/flask-mongoengine/default.nix
index 32a275177c2c..ecbce6299add 100644
--- a/pkgs/development/python-modules/flask-mongoengine/default.nix
+++ b/pkgs/development/python-modules/flask-mongoengine/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "flask-mongoengine";
-  version = "1.0.0";
+  version = "unstable-2023-10-17";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -23,10 +23,14 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "MongoEngine";
     repo = pname;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-YqEtW02VvEeUsLIHLz6+V6juMtWPEIk2tLoKTUdY6YE=";
+    # no new release since 2020. Mostly a dead project, but still used in current Flask applications.
+    # Newer release needed for compatibility with newer flask
+    rev = "d4526139cb1e2e94111ab7de96bb629d574c1690";
+    hash = "sha256-oMQU9Z8boc0q+0KzIQAZ8qSyxiITDY0M9FCg75S9MEY=";
   };
 
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = "v1.0.0";
+
   nativeBuildInputs = [
     setuptools
     setuptools-scm
