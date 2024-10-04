From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.keyutils: drop
Date: Fri, 04 Oct 2024 21:19:25 +0000
Message-ID: <346520.patch.b6e041cb9411@nixpkgs.nixlore.dev>
In-Reply-To: <346520@nixpkgs.nixlore.dev>
References: <346520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346520/commits/b6e041cb94115f4c4e04e6c8b15890d36fb5eeb9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream repository has been archived.
---
 .../python-modules/keyutils/default.nix       | 45 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 --
 3 files changed, 1 insertion(+), 49 deletions(-)
 delete mode 100644 pkgs/development/python-modules/keyutils/default.nix

diff --git a/pkgs/development/python-modules/keyutils/default.nix b/pkgs/development/python-modules/keyutils/default.nix
deleted file mode 100644
index e9b09ba1e0ec..000000000000
--- a/pkgs/development/python-modules/keyutils/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  cython,
-  fetchFromGitHub,
-  keyutils,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "keyutils";
-  version = "0.6";
-  format = "setuptools";
-
-  # github version comes bundled with tests
-  src = fetchFromGitHub {
-    owner = "sassoftware";
-    repo = "python-keyutils";
-    rev = version;
-    sha256 = "0pfqfr5xqgsqkxzrmj8xl2glyl4nbq0irs0k6ik7iy3gd3mxf5g1";
-  };
-
-  postPatch = ''
-    substituteInPlace setup.py --replace '"pytest-runner"' ""
-  '';
-
-  preBuild = ''
-    cython keyutils/_keyutils.pyx
-  '';
-
-  preCheck = ''
-    rm -rf keyutils
-  '';
-
-  buildInputs = [ keyutils ];
-  nativeBuildInputs = [ cython ];
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  meta = {
-    description = "Set of python bindings for keyutils";
-    homepage = "https://github.com/sassoftware/python-keyutils";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ primeos ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 9ee37c81127a..554c0523feb1 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -292,6 +292,7 @@ mapAliases ({
   Kajiki = kajiki; # added 2023-02-19
   keepkey_agent = keepkey-agent; # added 2024-01-06
   Keras = keras; # added 2021-11-25
+  keyutils = throw "keyutils has been removed because the upstream repository was archived in 2022"; # added 2024-10-04
   ldap = python-ldap; # added 2022-09-16
   lammps-cython = throw "lammps-cython no longer builds and is unmaintained"; # added 2021-07-04
   langchainplus-sdk = langsmith; # added 2023-08-01
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c1800dfbba93..3c94689ce57c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6745,10 +6745,6 @@ self: super: with self; {
 
   keystoneauth1 = callPackage ../development/python-modules/keystoneauth1 { };
 
-  keyutils = callPackage ../development/python-modules/keyutils {
-    inherit (pkgs) keyutils;
-  };
-
   khanaa = callPackage ../development/python-modules/khanaa {};
 
   kicad = toPythonModule (pkgs.kicad.override {
