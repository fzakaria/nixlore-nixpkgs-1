From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.backports-cached-property: remove
Date: Tue, 12 Nov 2024 13:02:10 +0000
Message-ID: <355418.patch.a45548f79e90@nixpkgs.nixlore.dev>
In-Reply-To: <355418@nixpkgs.nixlore.dev>
References: <355418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355418/commits/a45548f79e90ef35e68cae22471ebfb3e293f7b4
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

backports-cached-property has been removed, since we no longer need to
backport to python3.7
---
 .../backports-cached-property/default.nix     | 45 -------------------
 .../python-modules/curtsies/default.nix       |  3 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 4 files changed, 2 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/development/python-modules/backports-cached-property/default.nix

diff --git a/pkgs/development/python-modules/backports-cached-property/default.nix b/pkgs/development/python-modules/backports-cached-property/default.nix
deleted file mode 100644
index c2a0bc245915..000000000000
--- a/pkgs/development/python-modules/backports-cached-property/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pythonOlder,
-  setuptools-scm,
-  wheel,
-  pytestCheckHook,
-  pytest-mock,
-  pytest-sugar,
-}:
-
-buildPythonPackage rec {
-  pname = "backports-cached-property";
-  version = "1.0.2";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.8";
-
-  src = fetchFromGitHub {
-    owner = "penguinolog";
-    repo = "backports.cached_property";
-    rev = version;
-    hash = "sha256-rdgKbVQaELilPrN4ve8RbbaLiT14Xex0esy5vUX2ZBc=";
-  };
-
-  nativeBuildInputs = [ setuptools-scm ];
-
-  propagatedBuildInputs = [ wheel ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-mock
-    pytest-sugar
-  ];
-
-  pythonImportsCheck = [ "backports.cached_property" ];
-
-  meta = with lib; {
-    description = "Python 3.8 functools.cached_property backport to python 3.6";
-    homepage = "https://github.com/penguinolog/backports.cached_property";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ izorkin ];
-  };
-}
diff --git a/pkgs/development/python-modules/curtsies/default.nix b/pkgs/development/python-modules/curtsies/default.nix
index 7be20c559019..b979610a7411 100644
--- a/pkgs/development/python-modules/curtsies/default.nix
+++ b/pkgs/development/python-modules/curtsies/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  backports-cached-property,
   blessed,
   buildPythonPackage,
   cwcwidth,
@@ -29,7 +28,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     blessed
     cwcwidth
-  ] ++ lib.optionals (pythonOlder "3.8") [ backports-cached-property ];
+  ];
 
   nativeCheckInputs = [
     pyte
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 681d882159a4..57136e3d2326 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -68,6 +68,7 @@ mapAliases ({
   awkward0 = throw "awkward0 has been removed, use awkward instead"; # added 2022-12-13
   azure-functions-devops-build = throw "azure-functions-devops-build has been removed, because it is abandoned"; # added 2024-10-04
   Babel = babel; # added 2022-05-06
+  backports-cached-property = throw "backports-cached-property has been removed, since we no longer need to backport to python3.7"; # added 2024-11-12
   backports-shutil-get-terminal-size = throw "backports-shutil-get-terminal-size has been removed, since we no longer need to backport to python3.2"; # added 2024-11-12
   backports-shutil-which = throw "backports-shutil-which has been removed, since we no longer need to backport to python3.2"; # added 2024-11-12
   backports-zoneinfo = throw "backports-zoneinfo has been removed, since we no longer need to backport to python3.8"; # added 2024-11-12
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 14c411e3d193..3d87bd78de2d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1432,8 +1432,6 @@ self: super: with self; {
 
   backoff = callPackage ../development/python-modules/backoff { };
 
-  backports-cached-property = callPackage ../development/python-modules/backports-cached-property { };
-
   backports-datetime-fromisoformat = callPackage ../development/python-modules/backports-datetime-fromisoformat { };
 
   backports-entry-points-selectable = callPackage ../development/python-modules/backports-entry-points-selectable { };
