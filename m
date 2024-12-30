From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.py3to2: remove
Date: Mon, 30 Dec 2024 15:12:09 +0000
Message-ID: <369418.patch.aff1ca9f8f62@nixpkgs.nixlore.dev>
In-Reply-To: <369418@nixpkgs.nixlore.dev>
References: <369418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369418/commits/aff1ca9f8f62305761d5070d5e6c77e84cfb4462
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

py3to2 has been removed, since it is unmaintained
---
 .../python-modules/3to2/default.nix           | 35 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/development/python-modules/3to2/default.nix

diff --git a/pkgs/development/python-modules/3to2/default.nix b/pkgs/development/python-modules/3to2/default.nix
deleted file mode 100644
index 7832a765a05f..000000000000
--- a/pkgs/development/python-modules/3to2/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  pytest,
-}:
-
-buildPythonPackage rec {
-  pname = "py3to2";
-  version = "1.1.1";
-
-  src = fetchPypi {
-    inherit version;
-    pname = "3to2";
-    extension = "zip";
-    sha256 = "fef50b2b881ef743f269946e1090b77567b71bb9a9ce64b7f8e699b562ff685c";
-  };
-
-  nativeCheckInputs = [ pytest ];
-
-  checkPhase = ''
-    py.test lib3to2/tests
-  '';
-
-  # Test failing due to upstream issue (https://bitbucket.org/amentajo/lib3to2/issues/50/testsuite-fails-with-new-python-35)
-  doCheck = false;
-
-  meta = {
-    homepage = "https://bitbucket.org/amentajo/lib3to2";
-    description = "Refactors valid 3.x syntax into valid 2.x syntax, if a syntactical conversion is possible";
-    mainProgram = "3to2";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ mt-caret ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 83264b2be12a..1a400e018240 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -451,6 +451,7 @@ mapAliases ({
   py-radix = throw "py-radix has been removed, since it abandoned"; # added 2023-07-07
   py_stringmatching = py-stringmatching; # added 2023-11-12
   py17track = throw "py17track was removed because Home Assistant switched to pyseventeentrack"; # added 2024-08-08
+  py3to2 = throw "py3to2 has been removed, since it is unmaintained"; # added 2024-12-31
   pyalmond = throw "pyalmond has been removed, since its API endpoints have been shutdown"; # added 2023-02-02
   pyblake2 = throw "pyblake2 is deprecated in favor of hashlib"; # added 2023-04-23
   pyblock = throw "pyblock has been removed, since it is abandoned and broken"; # added 2023-06-20
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 67e850576181..ca857df87cc8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11254,8 +11254,6 @@ self: super: with self; {
 
   py3status = callPackage ../development/python-modules/py3status { };
 
-  py3to2 = callPackage ../development/python-modules/3to2 { };
-
   py4j = callPackage ../development/python-modules/py4j { };
 
   pyacaia-async = callPackage ../development/python-modules/pyacaia-async { };
