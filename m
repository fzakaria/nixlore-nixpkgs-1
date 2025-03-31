From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgroll: 0.8.0 -> 0.10.0
Date: Mon, 31 Mar 2025 02:57:03 +0000
Message-ID: <394776.patch.c7da4e2b54a4@nixpkgs.nixlore.dev>
In-Reply-To: <394776@nixpkgs.nixlore.dev>
References: <394776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394776/commits/c7da4e2b54a4d789a11af397604ad73fea8a986d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgroll/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pg/pgroll/package.nix b/pkgs/by-name/pg/pgroll/package.nix
index 3aadec005797..b3592a8a7392 100644
--- a/pkgs/by-name/pg/pgroll/package.nix
+++ b/pkgs/by-name/pg/pgroll/package.nix
@@ -5,22 +5,23 @@
   libpg_query,
   xxHash,
 }:
+
 buildGoModule rec {
   pname = "pgroll";
-  version = "0.8.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "xataio";
     repo = "pgroll";
     tag = "v${version}";
-    hash = "sha256-iRa1dCUKmGUBpWjQXgKGrVu69WaTGQD8XhKmNxkF0JI=";
+    hash = "sha256-AJ0dTvywbwwSHOwSPrAgTE9M1AMvo/GRj6L1dZM9Hz8=";
   };
 
-  vendorHash = "sha256-XTypaCEB0+cfAmN4UyDRQgiF7spQhkiH2jCwjhd3I8Y=";
+  proxyVendor = true;
 
-  excludedPackages = [
-    "dev"
-  ];
+  vendorHash = "sha256-olblf/mi/M9Zo4C/fR/Z11C+bAEFOy7bz7EXfMn8Akw=";
+
+  excludedPackages = [ "dev" ];
 
   buildInputs = [
     libpg_query
@@ -33,6 +34,7 @@ buildGoModule rec {
   meta = {
     description = "PostgreSQL zero-downtime migrations made easy";
     license = lib.licenses.asl20;
+    mainProgram = "pgroll";
     homepage = "https://github.com/xataio/pgroll";
     maintainers = with lib.maintainers; [ ilyakooo0 ];
   };
