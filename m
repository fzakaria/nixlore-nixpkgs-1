From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.h5py-mpi: remove unused patch
Date: Mon, 04 Nov 2024 12:27:07 +0000
Message-ID: <353635.patch.cc275e641f1a@nixpkgs.nixlore.dev>
In-Reply-To: <353635@nixpkgs.nixlore.dev>
References: <353635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353635/commits/cc275e641f1a0fb82616e84817bf21b65650767d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixup for https://github.com/NixOS/nixpkgs/commit/612942fb97418327a4674d53f4b39e27f283aa6a
---
 .../python-modules/h5py/mpi4py-requirement.patch    | 13 -------------
 1 file changed, 13 deletions(-)
 delete mode 100644 pkgs/development/python-modules/h5py/mpi4py-requirement.patch

diff --git a/pkgs/development/python-modules/h5py/mpi4py-requirement.patch b/pkgs/development/python-modules/h5py/mpi4py-requirement.patch
deleted file mode 100644
index b32e804ebe5f..000000000000
--- a/pkgs/development/python-modules/h5py/mpi4py-requirement.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/setup.py b/setup.py
-index b1463422..7f0c7b10 100755
---- a/setup.py
-+++ b/setup.py
-@@ -47,7 +47,7 @@ if setup_configure.mpi_enabled():
-     # incompatible with newer setuptools.
-     RUN_REQUIRES.append('mpi4py >=3.1.1')
-     SETUP_REQUIRES.append("mpi4py ==3.1.1; python_version<'3.11'")
--    SETUP_REQUIRES.append("mpi4py ==3.1.4; python_version>='3.11'")
-+    SETUP_REQUIRES.append("mpi4py >=3.1.4; python_version>='3.11'")
- 
- # Set the environment variable H5PY_SETUP_REQUIRES=0 if we need to skip
- # setup_requires for any reason.
