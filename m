From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pdfx: drop
Date: Sat, 05 Oct 2024 01:40:54 +0000
Message-ID: <346568.patch.243f4c9a89a6@nixpkgs.nixlore.dev>
In-Reply-To: <346568@nixpkgs.nixlore.dev>
References: <346568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346568/commits/243f4c9a89a672ac785b0334a6b1421fae2c8291
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pdfx/default.nix           | 42 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pdfx/default.nix

diff --git a/pkgs/development/python-modules/pdfx/default.nix b/pkgs/development/python-modules/pdfx/default.nix
deleted file mode 100644
index c8759c4601fe..000000000000
--- a/pkgs/development/python-modules/pdfx/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pdfminer-six,
-  chardet,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "pdfx";
-  version = "1.4.1";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "metachris";
-    repo = "pdfx";
-    rev = "v${version}";
-    hash = "sha256-POpP6XwcqwvImrtIiDjpnHoNE0MKapuPjxojo+ocBK0=";
-  };
-
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace "chardet==4.0.0" "chardet" \
-      --replace "pdfminer.six==20201018" "pdfminer.six"
-  '';
-
-  propagatedBuildInputs = [
-    pdfminer-six
-    chardet
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  meta = with lib; {
-    inherit (src.meta) homepage;
-    description = "Extract references (pdf, url, doi, arxiv) and metadata from a PDF";
-    mainProgram = "pdfx";
-    license = licenses.asl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 9ee37c81127a..b5a64c09dd63 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -385,6 +385,7 @@ mapAliases ({
   pcbnew-transition = pcbnewtransition; # added 2024-03-21
   pdfposter = throw "pdfposter was promoted to a top-level attribute"; # Added 2023-06-29
   pdfminer = pdfminer-six; # added 2022-05-25
+  pdfx = throw "pdfx has been removed because the upstream repository was archived in 2023"; # Added 2024-10-04
   pep257 = pydocstyle; # added 2022-04-12
   pixelmatch = "pixelmatch has been removed as it was unmaintained"; # Added 2024-08-18
   pkutils = throw "pkutils was removed as it was unused and is not applicable to modern Python build tools"; # added 2024-07-28
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 78749813f9fe..f287f8585b27 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9778,8 +9778,6 @@ self: super: with self; {
 
   pdftotext = callPackage ../development/python-modules/pdftotext { };
 
-  pdfx = callPackage ../development/python-modules/pdfx { };
-
   pdm-backend = callPackage ../development/python-modules/pdm-backend { };
 
   pdm-build-locked = callPackage ../development/python-modules/pdm-build-locked { };
