From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.dask: 2025.1.0 -> 2025.2.0
Date: Thu, 13 Feb 2025 23:24:43 +0000
Message-ID: <381896.patch.547b18b09c31@nixpkgs.nixlore.dev>
In-Reply-To: <381896@nixpkgs.nixlore.dev>
References: <381896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381896/commits/547b18b09c3125e6400b153e653e079ba967764f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dask/dask/compare/refs/tags/2025.1.0...2025.2.0

Changelog: https://docs.dask.org/en/latest/changelog.html
---
 pkgs/development/python-modules/dask/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dask/default.nix b/pkgs/development/python-modules/dask/default.nix
index d151090c4221..bc89b8ee9ce8 100644
--- a/pkgs/development/python-modules/dask/default.nix
+++ b/pkgs/development/python-modules/dask/default.nix
@@ -38,14 +38,14 @@
 
 buildPythonPackage rec {
   pname = "dask";
-  version = "2025.1.0";
+  version = "2025.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dask";
     repo = "dask";
     tag = version;
-    hash = "sha256-KBqOyf471mNg3L9dYmR7IRSltEtC+VgC+6ptsoKgVmM=";
+    hash = "sha256-PpgzlaVWKW+aLbFtDztNjBMI79pmsiS3uN8su75Rako=";
   };
 
   postPatch = ''
@@ -57,8 +57,8 @@ buildPythonPackage rec {
       --replace-fail "version=versioneer.get_version()," "version='${version}'," \
       --replace-fail "cmdclass=versioneer.get_cmdclass()," ""
 
-      substituteInPlace pyproject.toml \
-        --replace-fail ', "versioneer[toml]==0.29"' ""
+    substituteInPlace pyproject.toml \
+      --replace-fail ', "versioneer[toml]==0.29"' ""
   '';
 
   build-system = [ setuptools ];
