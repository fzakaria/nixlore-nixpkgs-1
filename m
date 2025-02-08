From: "ruro" <ruro.ruro@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.fn: remove
Date: Sat, 08 Feb 2025 17:01:05 +0000
Message-ID: <380403.patch.73339703edef@nixpkgs.nixlore.dev>
In-Reply-To: <380403@nixpkgs.nixlore.dev>
References: <380403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380403/commits/73339703edef5b926e1574ced2f863a811939f53
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/fn/default.nix | 39 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/development/python-modules/fn/default.nix

diff --git a/pkgs/development/python-modules/fn/default.nix b/pkgs/development/python-modules/fn/default.nix
deleted file mode 100644
index 186937474c9f..000000000000
--- a/pkgs/development/python-modules/fn/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchpatch,
-  fetchPypi,
-  pythonAtLeast,
-}:
-
-buildPythonPackage rec {
-  pname = "fn";
-  version = "0.4.3";
-  format = "setuptools";
-
-  # Python 3.11 changed the API of the `inspect` module and fn was never
-  # updated to adapt; last commit was in 2014.
-  disabled = pythonAtLeast "3.11";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1nmsjmn8jb4gp22ksx0j0hhdf4y0zm8rjykyy2i6flzimg6q1kgq";
-  };
-
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/kachayev/fn.py/commit/a54fc0bd8aeae277de2db726131d249ce607c0c2.patch";
-      hash = "sha256-I0ZISOgVibsc1k7gwSfeW6qV9PspQqdaHlRLr/IusQ8=";
-      excludes = [ "fn/monad.py" ];
-    })
-  ];
-
-  meta = with lib; {
-    description = ''
-      Functional programming in Python: implementation of missing
-      features to enjoy FP
-    '';
-    homepage = "https://github.com/kachayev/fn.py";
-    license = licenses.asl20;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 64b03f05f4cf..4fcd89a79536 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -238,6 +238,7 @@ mapAliases ({
   flufl_bounce = flufl-bounce; # added 2023-11-03
   flufl_i18n = flufl-i18n; # added 2023-11-03
   flufl_lock = flufl-lock; # added 2023-11-03
+  fn = throw "fn was removed, as it is no longer used by any package in nixpkgs, it is not compatible with python 3.11 or newer and it was last updated in 2014."; # added 2025-02-08
   forbiddenfruit = throw "forbiddenfruit has been removed, because it was unmaintained and relied on the nose test framework"; # added 2024-07-08
   FormEncode = formencode; # added 2023-02-19
   foundationdb51 = throw "foundationdb51 is no longer maintained, use foundationdb71 instead"; # added 2023-06-06
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a51a956972de..257a2d6e3ba2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4867,8 +4867,6 @@ self: super: with self; {
 
   flynt = callPackage ../development/python-modules/flynt { };
 
-  fn = callPackage ../development/python-modules/fn { };
-
   fnv-hash-fast = callPackage ../development/python-modules/fnv-hash-fast { };
 
   fnvhash = callPackage ../development/python-modules/fnvhash { };
