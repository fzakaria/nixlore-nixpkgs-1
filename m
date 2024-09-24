From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] python27Packages.coverage: drop
Date: Tue, 24 Sep 2024 17:43:04 +0000
Message-ID: <344257.patch.bf106581f58d@nixpkgs.nixlore.dev>
In-Reply-To: <344257@nixpkgs.nixlore.dev>
References: <344257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344257/commits/bf106581f58d2cbbffb8de21a5799255c36d2569
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python2-modules/coverage/default.nix      | 25 -------------------
 pkgs/top-level/python2-packages.nix           |  2 --
 2 files changed, 27 deletions(-)
 delete mode 100644 pkgs/development/python2-modules/coverage/default.nix

diff --git a/pkgs/development/python2-modules/coverage/default.nix b/pkgs/development/python2-modules/coverage/default.nix
deleted file mode 100644
index 94da2f4c7b43..000000000000
--- a/pkgs/development/python2-modules/coverage/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, mock
-}:
-
-buildPythonPackage rec {
-  pname = "coverage";
-  version = "5.5";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "ebe78fe9a0e874362175b02371bdfbee64d8edc42a044253ddf4ee7d3c15212c";
-  };
-
-  # No tests in archive
-  doCheck = false;
-  nativeCheckInputs = [ mock ];
-
-  meta = {
-    description = "Code coverage measurement for python";
-    homepage = "https://coverage.readthedocs.io/";
-    license = lib.licenses.bsd3;
-  };
-}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index a135e5696f7b..6985fb8c4984 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -17,8 +17,6 @@ with self; with super; {
 
   contextlib2 = callPackage ../development/python2-modules/contextlib2 { };
 
-  coverage = callPackage ../development/python2-modules/coverage { };
-
   enum = callPackage ../development/python2-modules/enum { };
 
   filelock =  callPackage ../development/python2-modules/filelock { };
