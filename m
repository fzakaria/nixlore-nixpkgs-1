From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dugong: deprecate
Date: Thu, 12 Dec 2024 21:58:37 +0000
Message-ID: <364731.patch.e4d990c80aa2@nixpkgs.nixlore.dev>
In-Reply-To: <364731@nixpkgs.nixlore.dev>
References: <364731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364731/commits/e4d990c80aa297a2be2ff80c3180f798b850f824
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dugong/default.nix         | 38 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 40 deletions(-)
 delete mode 100644 pkgs/development/python-modules/dugong/default.nix

diff --git a/pkgs/development/python-modules/dugong/default.nix b/pkgs/development/python-modules/dugong/default.nix
deleted file mode 100644
index 345161c8350f..000000000000
--- a/pkgs/development/python-modules/dugong/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pythonOlder,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "dugong";
-  version = "3.8.1";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "python-dugong";
-    repo = "python-dugong";
-    rev = "release-${version}";
-    sha256 = "1063c1779idc5nrjzfv5w1xqvyy3crapb2a2xll9y6xphxclnkjc";
-  };
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  # Lots of tests hang during teardown with:
-  #   ssl.SSLEOFError: EOF occurred in violation of protocol (_ssl.c:2396)
-  doCheck = pythonOlder "3.10";
-
-  pythonImportsCheck = [ "dugong" ];
-
-  meta = with lib; {
-    description = "HTTP 1.1 client designed for REST-ful APIs";
-    homepage = "https://github.com/python-dugong/python-dugong/";
-    license = with licenses; [
-      psfl
-      asl20
-    ];
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 5d188743792e..3df5c819cedd 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -182,6 +182,7 @@ mapAliases ({
   doctest-ignore-unicode = throw "doctest-ignore-unicode has been removed since it has been unmaintained for 11 years"; # added 2024-05-20
   dogpile_cache = dogpile-cache; # added 2021-10-28
   dogpile-core = throw "dogpile-core is no longer maintained, use dogpile-cache instead"; # added 2021-11-20
+  dugong = throw "dugong is unmaintained since 2022 and has therefore been removed"; # added 2024-12-12
   eebrightbox = throw "eebrightbox is unmaintained upstream and has therefore been removed"; # added 2022-02-03
   EasyProcess = easyprocess; # added 2023-02-19
   email_validator = email-validator; # added 2022-06-22
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 24b154a3183b..3f8270527c48 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3914,8 +3914,6 @@ self: super: with self; {
 
   dufte = callPackage ../development/python-modules/dufte { };
 
-  dugong = callPackage ../development/python-modules/dugong { };
-
   dukpy = callPackage ../development/python-modules/dukpy { };
 
   dulwich = callPackage ../development/python-modules/dulwich {
