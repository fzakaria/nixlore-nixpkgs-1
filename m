From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.azure-functions-devops-build: remove
Date: Fri, 04 Oct 2024 10:01:00 +0000
Message-ID: <346391.patch.8a7605d779a2@nixpkgs.nixlore.dev>
In-Reply-To: <346391@nixpkgs.nixlore.dev>
References: <346391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346391/commits/8a7605d779a2012dc73f32a5e2aa90ca1e543077
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

azure-functions-devops-build has been removed, because it is abandoned
---
 .../azure-functions-devops-build/default.nix  | 38 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 40 deletions(-)
 delete mode 100644 pkgs/development/python-modules/azure-functions-devops-build/default.nix

diff --git a/pkgs/development/python-modules/azure-functions-devops-build/default.nix b/pkgs/development/python-modules/azure-functions-devops-build/default.nix
deleted file mode 100644
index a07ca228b92e..000000000000
--- a/pkgs/development/python-modules/azure-functions-devops-build/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  jinja2,
-  msrest,
-  vsts,
-}:
-
-buildPythonPackage rec {
-  version = "0.0.22";
-  format = "setuptools";
-  pname = "azure-functions-devops-build";
-
-  src = fetchFromGitHub {
-    owner = "Azure";
-    repo = "azure-functions-devops-build";
-    # rev picked based on pypi release date
-    rev = "c8249670acc77333e3de8b21dec60faf7ecf0951";
-    sha256 = "1slc7jd92v9q1qg1yacnrpi2a7hi7iw61wzbzfd6wx9q63pw9yqi";
-  };
-
-  propagatedBuildInputs = [
-    jinja2
-    msrest
-    vsts
-  ];
-
-  # circular dependency with azure-cli-core
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Integrate Azure Functions with Azure DevOps. Specifically made for the Azure CLI";
-    homepage = "https://github.com/Azure/azure-functions-devops-build";
-    license = licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 9ee37c81127a..f1e9c3c77225 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -62,6 +62,7 @@ mapAliases ({
   atsim_potentials = atsim-potentials; # added 2023-10-08
   inherit (super.pkgs) autotrash; # added 2024-09-23
   awkward0 = throw "awkward0 has been removed, use awkward instead"; # added 2022-12-13
+  azure-functions-devops-build = throw "azure-functions-devops-build has been removed, because it is abandoned"; # added 2024-10-04
   Babel = babel; # added 2022-05-06
   backports_csv = throw "backports_csv has been removed, since we no longer need to backport to python2"; # added 2023-07-28
   backports_functools_lru_cache = throw "backports_functools_lru_cache has been removed, since we no longer need to backport to python3.2"; # added 2023-07-28
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e26247c259f2..23a4b1316068 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1149,8 +1149,6 @@ self: super: with self; {
 
   azure-eventhub = callPackage ../development/python-modules/azure-eventhub { };
 
-  azure-functions-devops-build = callPackage ../development/python-modules/azure-functions-devops-build { };
-
   azure-graphrbac = callPackage ../development/python-modules/azure-graphrbac { };
 
   azure-identity = callPackage ../development/python-modules/azure-identity { };
