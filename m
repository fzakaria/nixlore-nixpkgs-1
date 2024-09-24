From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] python27Packages.mock: drop
Date: Tue, 24 Sep 2024 17:43:06 +0000
Message-ID: <344257.patch.ac20549b2fd2@nixpkgs.nixlore.dev>
In-Reply-To: <344257@nixpkgs.nixlore.dev>
References: <344257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344257/commits/ac20549b2fd20028aa92b0f51fa665776f2a641a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python2-modules/mock/default.nix          | 41 -------------------
 pkgs/top-level/python2-packages.nix           |  2 -
 2 files changed, 43 deletions(-)
 delete mode 100644 pkgs/development/python2-modules/mock/default.nix

diff --git a/pkgs/development/python2-modules/mock/default.nix b/pkgs/development/python2-modules/mock/default.nix
deleted file mode 100644
index a343acfffaa1..000000000000
--- a/pkgs/development/python2-modules/mock/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, isPy27
-, funcsigs
-, six
-, pbr
-, unittestCheckHook
-, pytest
-}:
-
-buildPythonPackage rec {
-  pname = "mock";
-  version = "3.0.5";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "83657d894c90d5681d62155c82bda9c1187827525880eda8ff5df4ec813437c3";
-  };
-
-  propagatedBuildInputs = [ six pbr ] ++ lib.optionals isPy27 [ funcsigs ];
-
-  # On PyPy for Python 2.7 in particular, Mock's tests have a known failure.
-  # Mock upstream has a decoration to disable the failing test and make
-  # everything pass, but it is not yet released. The commit:
-  # https://github.com/testing-cabal/mock/commit/73bfd51b7185#diff-354f30a63fb0907d4ad57269548329e3L12
-  #doCheck = !(python.isPyPy && python.isPy27);
-  doCheck = false; # Infinite recursion pytest
-
-  nativeCheckInputs = [
-    unittestCheckHook
-    pytest
-  ];
-
-  meta = with lib; {
-    description = "Mock objects for Python";
-    homepage = "http://python-mock.sourceforge.net/";
-    license = licenses.bsd2;
-  };
-
-}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 6985fb8c4984..06cf85c5e664 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -29,8 +29,6 @@ with self; with super; {
 
   markupsafe = callPackage ../development/python2-modules/markupsafe { };
 
-  mock = callPackage ../development/python2-modules/mock { };
-
   more-itertools = callPackage ../development/python2-modules/more-itertools { };
 
   # ninja python stub was created to help simplify python builds using PyPA's
