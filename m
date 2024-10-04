From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.flask-babelex: drop
Date: Fri, 04 Oct 2024 03:48:08 +0000
Message-ID: <346313.patch.c9ad39caed74@nixpkgs.nixlore.dev>
In-Reply-To: <346313@nixpkgs.nixlore.dev>
References: <346313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346313/commits/c9ad39caed742ab46c991a16389276e346fa7c18
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

broken and no packages depend on this.
---
 .../python-modules/flask-babelex/default.nix  | 54 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 56 deletions(-)
 delete mode 100644 pkgs/development/python-modules/flask-babelex/default.nix

diff --git a/pkgs/development/python-modules/flask-babelex/default.nix b/pkgs/development/python-modules/flask-babelex/default.nix
deleted file mode 100644
index 6fc4381c602f..000000000000
--- a/pkgs/development/python-modules/flask-babelex/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  flask,
-  babel,
-  speaklater,
-  jinja2,
-  pytestCheckHook,
-  pytz,
-}:
-
-buildPythonPackage rec {
-  pname = "flask-babelex";
-  version = "0.9.4";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit version;
-    pname = "Flask-BabelEx";
-    sha256 = "09yfr8hlwvpgvq8kp1y7qbnnl0q28hi0348bv199ssiqx779r99r";
-  };
-
-  propagatedBuildInputs = [
-    flask
-    babel
-    speaklater
-    jinja2
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytz
-  ];
-
-  pytestFlagsArray = [ "tests/tests.py" ];
-
-  disabledTests = [
-    # Disabled 3 tests failing due to string representations of dates:
-    # Like "12. April 2010 um 15:46:00 MESZ" != 12. "April 2010 15:46:00 MESZ"
-    "test_init_app"
-    "test_custom_locale_selector"
-    "test_basics"
-    "test_non_initialized"
-    "test_refreshing"
-  ];
-
-  meta = with lib; {
-    description = "Adds i18n/l10n support to Flask applications";
-    homepage = "https://github.com/mrjoes/flask-babelex";
-    license = licenses.bsd3;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e26247c259f2..a1a273db6484 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4493,8 +4493,6 @@ self: super: with self; {
 
   flask-babel = callPackage ../development/python-modules/flask-babel { };
 
-  flask-babelex = callPackage ../development/python-modules/flask-babelex { };
-
   flask-bcrypt = callPackage ../development/python-modules/flask-bcrypt { };
 
   flask-bootstrap = callPackage ../development/python-modules/flask-bootstrap { };
