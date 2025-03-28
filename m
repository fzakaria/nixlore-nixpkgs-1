From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.flask-security: 5.5.2 -> 5.6.1
Date: Fri, 28 Mar 2025 10:22:05 +0000
Message-ID: <393954.patch.5b68455c0bb4@nixpkgs.nixlore.dev>
In-Reply-To: <393954@nixpkgs.nixlore.dev>
References: <393954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393954/commits/5b68455c0bb4555663585f4ace616c735f45117e
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/pallets-eco/flask-security/blob/main/CHANGES.rst

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 .../python-modules/flask-security/default.nix       | 12 ++----------
 .../flask-security/fix_test_basic.patch             | 13 -------------
 2 files changed, 2 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/development/python-modules/flask-security/fix_test_basic.patch

diff --git a/pkgs/development/python-modules/flask-security/default.nix b/pkgs/development/python-modules/flask-security/default.nix
index b29aaa91091e..4564b9833f28 100644
--- a/pkgs/development/python-modules/flask-security/default.nix
+++ b/pkgs/development/python-modules/flask-security/default.nix
@@ -52,7 +52,7 @@
 
 buildPythonPackage rec {
   pname = "flask-security";
-  version = "5.5.2";
+  version = "5.6.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -61,19 +61,11 @@ buildPythonPackage rec {
     owner = "pallets-eco";
     repo = "flask-security";
     tag = version;
-    hash = "sha256-RGRwgrDFe+0v8NYyajMikdoi1DQf1I+B5y8KJyF+cZs=";
+    hash = "sha256-sAO8wQd/YgPbi5+nQmkmmcTg7DJPYdUoT/EOMUpzr/M=";
   };
 
-  patches = [
-    # https://github.com/pallets-eco/flask-security/pull/1040
-    ./fix_test_basic.patch
-  ];
-
   build-system = [ flit-core ];
 
-  # flask-login>=0.6.2 not satisfied by version 0.7.0.dev0
-  pythonRelaxDeps = [ "flask-login" ];
-
   dependencies = [
     email-validator
     flask
diff --git a/pkgs/development/python-modules/flask-security/fix_test_basic.patch b/pkgs/development/python-modules/flask-security/fix_test_basic.patch
deleted file mode 100644
index f7ecfd8e9433..000000000000
--- a/pkgs/development/python-modules/flask-security/fix_test_basic.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/tests/test_basic.py b/tests/test_basic.py
-index d52be429..09dfa8e4 100644
---- a/tests/test_basic.py
-+++ b/tests/test_basic.py
-@@ -157,6 +157,8 @@ def test_authenticate_with_subdomain_next(app, client, get_message):
- 
- @pytest.mark.settings(subdomain="auth")
- def test_authenticate_with_root_domain_next(app, client, get_message):
-+    # As of Flask 3.1 this must be explicitly set.
-+    app.subdomain_matching = True
-     app.config["SERVER_NAME"] = "lp.com"
-     app.config["SECURITY_REDIRECT_ALLOW_SUBDOMAINS"] = True
-     data = dict(email="matt@lp.com", password="password")
\ No newline at end of file
