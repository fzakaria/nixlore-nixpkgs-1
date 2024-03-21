From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.cram: remove
Date: Thu, 21 Mar 2024 17:18:14 +0000
Message-ID: <297772.patch.93844414d940@nixpkgs.nixlore.dev>
In-Reply-To: <297772@nixpkgs.nixlore.dev>
References: <297772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297772/commits/93844414d940d4645af90ce749a62f4e90a53f04
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cram has been removed, as it is abandoned and archived
---
 .../python-modules/cram/default.nix           | 34 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/development/python-modules/cram/default.nix

diff --git a/pkgs/development/python-modules/cram/default.nix b/pkgs/development/python-modules/cram/default.nix
deleted file mode 100644
index 4efc13b53038..000000000000
--- a/pkgs/development/python-modules/cram/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{stdenv, lib, buildPythonPackage, fetchPypi, bash, which}:
-
-buildPythonPackage rec {
-  version = "0.7";
-  format = "setuptools";
-  pname = "cram";
-
-  nativeCheckInputs = [ which ];
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0bvz6fwdi55rkrz3f50zsy35gvvwhlppki2yml5bj5ffy9d499vx";
-  };
-
-  postPatch = ''
-    patchShebangs scripts/cram
-    substituteInPlace tests/test.t \
-      --replace "/bin/bash" "${bash}/bin/bash"
-  '';
-
-  checkPhase = ''
-    scripts/cram tests
-  '';
-
-  meta = {
-    description = "A simple testing framework for command line applications";
-    mainProgram = "cram";
-    homepage = "https://bitheap.org/cram/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ jluttine ];
-    # Tests fail on i686: https://hydra.nixos.org/build/52896671/nixlog/4
-    broken = stdenv.isi686;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index fed4bac69f27..0b9c060892eb 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -91,6 +91,7 @@ mapAliases ({
   coronavirus = throw "coronavirus was removed, because the source is not providing the data anymore."; # added 2023-05-04
   covCore = cov-core; # added 2024-01-03
   cozy = throw "cozy was removed because it was not actually https://pypi.org/project/Cozy/."; # added 2022-01-14
+  cram = throw "cram has been removed, as it is abandoned and archived"; # added 2024-03-22
   cryptography_vectors = "cryptography_vectors is no longer exposed in python*Packages because it is used for testing cryptography only."; # Added 2022-03-23
   cx_Freeze = cx-freeze; # added 2023-08-02
   cx_oracle = cx-oracle; # added 2024-01-03
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3cc1a4a793e6..b4ca308eff24 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2457,8 +2457,6 @@ self: super: with self; {
 
   cpyparsing = callPackage ../development/python-modules/cpyparsing { };
 
-  cram = callPackage ../development/python-modules/cram { };
-
   cramjam = callPackage ../development/python-modules/cramjam { };
 
   crashtest = callPackage ../development/python-modules/crashtest { };
