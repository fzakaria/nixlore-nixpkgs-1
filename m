From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/36] proxsuite: python import check
Date: Wed, 18 Sep 2024 08:11:56 +0000
Message-ID: <342751.patch.f49ed4e55881@nixpkgs.nixlore.dev>
In-Reply-To: <342751@nixpkgs.nixlore.dev>
References: <342751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342751/commits/f49ed4e558818197ab3576ed91d24d28d053e311
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxsuite/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/proxsuite/package.nix b/pkgs/by-name/pr/proxsuite/package.nix
index 248be6e3e1fa..2727d13022f5 100644
--- a/pkgs/by-name/pr/proxsuite/package.nix
+++ b/pkgs/by-name/pr/proxsuite/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     doxygen
     graphviz
-  ];
+  ] ++ lib.optional pythonSupport python3Packages.pythonImportsCheckHook;
   propagatedBuildInputs = [
     cereal_1_3_2
     eigen
@@ -77,6 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
   preBuild = "export XDG_CACHE_HOME=$(mktemp -d)";
 
   doCheck = true;
+  pythonImportsCheck = [ "proxsuite" ];
 
   meta = {
     description = "The Advanced Proximal Optimization Toolbox";
