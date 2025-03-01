From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.mwcli: drop (unmaintained)
Date: Sat, 01 Mar 2025 14:32:53 +0000
Message-ID: <386111.patch.f1392e695aef@nixpkgs.nixlore.dev>
In-Reply-To: <386111@nixpkgs.nixlore.dev>
References: <386111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386111/commits/f1392e695aeff1c4cc917e98d004542cfe3609bc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mwcli/default.nix          | 36 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 38 deletions(-)
 delete mode 100644 pkgs/development/python-modules/mwcli/default.nix

diff --git a/pkgs/development/python-modules/mwcli/default.nix b/pkgs/development/python-modules/mwcli/default.nix
deleted file mode 100644
index 9c644cf9c41b..000000000000
--- a/pkgs/development/python-modules/mwcli/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  docopt,
-  para,
-}:
-
-buildPythonPackage rec {
-  pname = "mwcli";
-  version = "0.0.3";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-ADMb0P8WtXIcnGJ02R4l/TVfRewHc8ig45JurAWHGaA=";
-  };
-
-  # Prevent circular dependency
-  pythonRemoveDeps = [ "mwxml" ];
-
-  propagatedBuildInputs = [
-    docopt
-    para
-  ];
-
-  # Tests require mwxml which itself depends on this package (circular dependency)
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Set of helper functions and classes for mediawiki-utilities command-line utilities";
-    homepage = "https://github.com/mediawiki-utilities/python-mwcli";
-    license = licenses.mit;
-    maintainers = with maintainers; [ GaetanLepage ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 23ae502df25c..d93c451bf2c6 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -389,6 +389,7 @@ mapAliases ({
   mrkd = throw "mrkd has been promoted to a top-level attribute name: `pkgs.mrkd`"; # added 2023-08-01
   multi_key_dict = multi-key-dict; # added 2023-11-05
   mutmut = throw "mutmut has been promoted to a top-level attribute name: `pkgs.mutmut`"; # added 2022-10-02
+  mwcli = throw "mwcli has been removed because it is unmaintained"; # added 2025-03-01
   n3fit = throw "n3fit has been removed since it relies on a dependency that was removed"; # added 2024-08-24
   nbmerge = throw "nbmerge has moved to pkgs.nbmerge"; # added 2024-07-05
   mypy-boto3-alexaforbusiness = throw "mypy-boto3-alexaforbusiness was removed because it is unmaintained"; # added 2024-09-04
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c9f6b609a007..8b9c1b266039 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8748,8 +8748,6 @@ self: super: with self; {
 
   mujson = callPackage ../development/python-modules/mujson { };
 
-  mwcli = callPackage ../development/python-modules/mwcli { };
-
   mwclient = callPackage ../development/python-modules/mwclient { };
 
   mwdblib = callPackage ../development/python-modules/mwdblib { };
