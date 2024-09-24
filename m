From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] python27Packages.pytest-xdist: drop
Date: Tue, 24 Sep 2024 17:43:03 +0000
Message-ID: <344257.patch.413011f46707@nixpkgs.nixlore.dev>
In-Reply-To: <344257@nixpkgs.nixlore.dev>
References: <344257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344257/commits/413011f467071201cc7807d3ee34e41d325d4404
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python2-modules/pytest-xdist/default.nix  | 36 -------------------
 pkgs/top-level/python2-packages.nix           |  2 --
 2 files changed, 38 deletions(-)
 delete mode 100644 pkgs/development/python2-modules/pytest-xdist/default.nix

diff --git a/pkgs/development/python2-modules/pytest-xdist/default.nix b/pkgs/development/python2-modules/pytest-xdist/default.nix
deleted file mode 100644
index 5da424a0c302..000000000000
--- a/pkgs/development/python2-modules/pytest-xdist/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, fetchPypi, buildPythonPackage, execnet, pytest
-, setuptools-scm, pytest-forked, filelock, psutil, six, isPy3k }:
-
-buildPythonPackage rec {
-  pname = "pytest-xdist";
-  version = "1.34.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1vh4ps32lp5ignch5adbl3pgchvigdfmrl6qpmhxih54wa1qw3il";
-  };
-
-  nativeBuildInputs = [ setuptools-scm pytest ];
-  nativeCheckInputs = [ pytest filelock ];
-  propagatedBuildInputs = [ execnet pytest-forked psutil six ];
-
-  # Encountered a memory leak
-  # https://github.com/pytest-dev/pytest-xdist/issues/462
-  doCheck = !isPy3k;
-
-  checkPhase = ''
-    # Excluded tests access file system
-    py.test testing -k "not test_distribution_rsyncdirs_example \
-                    and not test_rsync_popen_with_path \
-                    and not test_popen_rsync_subdir \
-                    and not test_init_rsync_roots \
-                    and not test_rsyncignore"
-  '';
-
-  meta = with lib; {
-    description = "py.test xdist plugin for distributed testing and loop-on-failing modes";
-    homepage = "https://github.com/pytest-dev/pytest-xdist";
-    license = licenses.mit;
-    maintainers = with maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 7015fe5b067a..a135e5696f7b 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -57,8 +57,6 @@ with self; with super; {
       };
     };
 
-  pytest-xdist = callPackage ../development/python2-modules/pytest-xdist { };
-
   recoll = disabled super.recoll;
 
   rivet = disabled super.rivet;
