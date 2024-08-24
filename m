From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/39] python312Packages.snakemake-storage-plugin-xrootd: modernize
Date: Sat, 24 Aug 2024 00:37:37 +0000
Message-ID: <336899.patch.9ab933e191fe@nixpkgs.nixlore.dev>
In-Reply-To: <336899@nixpkgs.nixlore.dev>
References: <336899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336899/commits/9ab933e191fe422e2748db6840fdf9ab00cf86cf
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../snakemake-storage-plugin-xrootd/default.nix       | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/snakemake-storage-plugin-xrootd/default.nix b/pkgs/development/python-modules/snakemake-storage-plugin-xrootd/default.nix
index 264dcf516d17..3f67ce74218f 100644
--- a/pkgs/development/python-modules/snakemake-storage-plugin-xrootd/default.nix
+++ b/pkgs/development/python-modules/snakemake-storage-plugin-xrootd/default.nix
@@ -12,7 +12,7 @@
 buildPythonPackage rec {
   pname = "snakemake-storage-plugin-xrootd";
   version = "unstable-2023-12-16";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "snakemake";
@@ -22,14 +22,11 @@ buildPythonPackage rec {
   };
 
   # xrootd<6.0.0,>=5.6.4 not satisfied by version 5.7rc20240303
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace 'xrootd = "^5.6.4"' ""
-  '';
+  pythonRelaxDeps = [ "xrootd" ];
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     snakemake-interface-storage-plugins
     snakemake-interface-common
     xrootd
