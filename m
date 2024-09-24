From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] python27Packages.pycairo: drop
Date: Tue, 24 Sep 2024 17:43:00 +0000
Message-ID: <344257.patch.04e0a8c33ca7@nixpkgs.nixlore.dev>
In-Reply-To: <344257@nixpkgs.nixlore.dev>
References: <344257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344257/commits/04e0a8c33ca7238e15afe7f422bb479a85456891
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python2-modules/pycairo/default.nix       | 62 -------------------
 pkgs/top-level/python2-packages.nix           |  4 --
 2 files changed, 66 deletions(-)
 delete mode 100644 pkgs/development/python2-modules/pycairo/default.nix

diff --git a/pkgs/development/python2-modules/pycairo/default.nix b/pkgs/development/python2-modules/pycairo/default.nix
deleted file mode 100644
index 97fe85a99907..000000000000
--- a/pkgs/development/python2-modules/pycairo/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ lib
-, fetchFromGitHub
-, fetchpatch
-, meson
-, ninja
-, buildPythonPackage
-, pytest
-, pkg-config
-, cairo
-, python
-}:
-
-buildPythonPackage rec {
-  pname = "pycairo";
-  version = "1.18.2";
-
-  format = "other";
-
-  src = fetchFromGitHub {
-    owner = "pygobject";
-    repo = "pycairo";
-    rev = "v${version}";
-    sha256 = "142145a2whvlk92jijrbf3i2bqrzmspwpysj0bfypw0krzi0aa6j";
-  };
-
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/pygobject/pycairo/commit/678edd94d8a6dfb5d51f9c3549e6ee8c90a73744.patch";
-      sha256 = "sha256-HmP69tUGYxZvJ/M9FJHwHTCjb9Kf4aWRyMT4wSymrT0=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    cairo
-  ];
-
-  # HACK: Don't use the pytestCheckHook because PYTHONPATH
-  # will be added by the Python setuptook breaking meson.
-  checkPhase = ''
-    ${pytest}/bin/pytest
-  '';
-
-  mesonFlags = [
-    # This is only used for figuring out what version of Python is in
-    # use, and related stuff like figuring out what the install prefix
-    # should be, but it does need to be able to execute Python code.
-    "-Dpython=${python.pythonOnBuildForHost.interpreter}"
-  ];
-
-  meta = with lib; {
-    description = "Python 2 bindings for cairo";
-    homepage = "https://pycairo.readthedocs.io/";
-    license = with licenses; [ lgpl21Only mpl11 ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  };
-}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 31e4514248b5..c99ef9010243 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -47,10 +47,6 @@ with self; with super; {
 
   pluggy = callPackage ../development/python2-modules/pluggy { };
 
-  pycairo = callPackage ../development/python2-modules/pycairo {
-    inherit (pkgs.buildPackages) meson;
-  };
-
   pyparsing = callPackage ../development/python2-modules/pyparsing { };
 
   pytest = pytest_4;
