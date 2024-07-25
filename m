From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.yanc: drop
Date: Thu, 25 Jul 2024 19:18:20 +0000
Message-ID: <329978.patch.bd081b709bdb@nixpkgs.nixlore.dev>
In-Reply-To: <329978@nixpkgs.nixlore.dev>
References: <329978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329978/commits/bd081b709bdb519477dfda87b741836096842227
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/preggy/default.nix         | 12 ++-----
 .../python-modules/yanc/default.nix           | 34 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 4 files changed, 3 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/development/python-modules/yanc/default.nix

diff --git a/pkgs/development/python-modules/preggy/default.nix b/pkgs/development/python-modules/preggy/default.nix
index 5c4241a6477e..4281e6de0edf 100644
--- a/pkgs/development/python-modules/preggy/default.nix
+++ b/pkgs/development/python-modules/preggy/default.nix
@@ -4,8 +4,7 @@
   fetchPypi,
   six,
   unidecode,
-  nose,
-  yanc,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -17,20 +16,13 @@ buildPythonPackage rec {
     six
     unidecode
   ];
-  nativeCheckInputs = [
-    nose
-    yanc
-  ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "25ba803afde4f35ef543a60915ced2e634926235064df717c3cb3e4e3eb4670c";
   };
 
-  checkPhase = ''
-    nosetests .
-  '';
-
   meta = with lib; {
     description = "Assertion library for Python";
     homepage = "http://heynemann.github.io/preggy/";
diff --git a/pkgs/development/python-modules/yanc/default.nix b/pkgs/development/python-modules/yanc/default.nix
deleted file mode 100644
index 30d0e302cd43..000000000000
--- a/pkgs/development/python-modules/yanc/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  pythonOlder,
-  fetchPypi,
-  nose,
-}:
-
-buildPythonPackage rec {
-  pname = "yanc";
-  version = "0.3.3";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0z35bkk9phs40lf5061k1plhjdl5fskm0dmdikrsqi1bjihnxp8w";
-  };
-
-  # Tests fail on Python>=3.5. See: https://github.com/0compute/yanc/issues/10
-  doCheck = pythonOlder "3.5";
-
-  nativeCheckInputs = [ nose ];
-
-  checkPhase = ''
-    nosetests .
-  '';
-
-  meta = with lib; {
-    description = "Yet another nose colorer";
-    homepage = "https://github.com/0compute/yanc";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ jluttine ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 1798f32356a7..f6de98456025 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -613,6 +613,7 @@ mapAliases ({
   xenomapper = throw "xenomapper was moved to pkgs.xenomapper"; # added 2021-12-31
   XlsxWriter = xlsxwriter; # added 2023-02-19
   Yapsy = yapsy; # added 2023-02-19
+  yanc  = throw "yanc has been removed because it relies on nose"; # added 2024-07-27
   z3 = z3-solver; # added 2023-12-03
   zake = throw "zake has been removed because it is abandoned"; # added 2023-06-20
   zc_buildout_nix = throw "zc_buildout_nix was pinned to a version no longer compatible with other modules";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7c5ac7cbb3fc..471b28c8f03d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17564,8 +17564,6 @@ self: super: with self; {
 
   yamlordereddictloader = callPackage ../development/python-modules/yamlordereddictloader { };
 
-  yanc = callPackage ../development/python-modules/yanc { };
-
   yangson = callPackage ../development/python-modules/yangson { };
 
   yapf = callPackage ../development/python-modules/yapf { };
