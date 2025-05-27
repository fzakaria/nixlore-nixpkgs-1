From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.percol: remove
Date: Tue, 27 May 2025 21:48:34 +0000
Message-ID: <411544.patch.99e64c34c2c1@nixpkgs.nixlore.dev>
In-Reply-To: <411544@nixpkgs.nixlore.dev>
References: <411544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411544/commits/99e64c34c2c17ee34d825e320c227d458367cab6
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not used by anything else, unmaintained since 2019
---
 .../python-modules/percol/default.nix         | 33 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/development/python-modules/percol/default.nix

diff --git a/pkgs/development/python-modules/percol/default.nix b/pkgs/development/python-modules/percol/default.nix
deleted file mode 100644
index 1710fb7db566..000000000000
--- a/pkgs/development/python-modules/percol/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  cmigemo,
-}:
-
-buildPythonPackage {
-  pname = "percol";
-  version = "unstable-2019-07-24";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "mooz";
-    repo = "percol";
-    rev = "4b28037e328da3d0fe8165c11b800cbaddcb525e";
-    sha256 = "07sq3517wzn04j2dzlmczmcvx3w6r7xnzz3634zgf1zi6dbr2a3g";
-  };
-
-  propagatedBuildInputs = [ cmigemo ];
-
-  # package has no tests
-  doCheck = false;
-  pythonImportsCheck = [ "percol" ];
-
-  meta = with lib; {
-    homepage = "https://github.com/mooz/percol";
-    description = "Adds flavor of interactive filtering to the traditional pipe concept of shell";
-    mainProgram = "percol";
-    license = licenses.mit;
-    maintainers = with maintainers; [ koral ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a49d67cfe7ed..c71eb7bc8423 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -485,6 +485,7 @@ mapAliases ({
   pdfminer = pdfminer-six; # added 2022-05-25
   pdfx = throw "pdfx has been removed because the upstream repository was archived in 2023"; # Added 2024-10-04
   pep257 = pydocstyle; # added 2022-04-12
+  percol = throw "percol has been removed because it hasn't been updated since 2019"; # added 2025-05-25
   pillow-simd = throw "pillow-simd has been removed for lagging behind pillow upstream, which exposes it to various security issues."; # Added 2024-10-24
   pipenv-poetry-migrate = throw "pipenv-poetry-migrate was promoted to a top-level attribute"; # added 2025-01-14
   pixelmatch = "pixelmatch has been removed as it was unmaintained"; # Added 2024-08-18
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 322f955fc066..5f9e1f41dd84 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11054,8 +11054,6 @@ self: super: with self; {
 
   peppercorn = callPackage ../development/python-modules/peppercorn { };
 
-  percol = callPackage ../development/python-modules/percol { };
-
   perfplot = callPackage ../development/python-modules/perfplot { };
 
   periodictable = callPackage ../development/python-modules/periodictable { };
