From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-mail: 0.11.6-unstable-2025-02-04 -> 0.11.7
Date: Mon, 07 Apr 2025 20:33:25 +0000
Message-ID: <396912.patch.2f19936d3e8a@nixpkgs.nixlore.dev>
In-Reply-To: <396912@nixpkgs.nixlore.dev>
References: <396912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396912/commits/2f19936d3e8a5f8c27a7764289001029f3e2db0e
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart-mail/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
index c95600e836c4..714b7d6535ee 100644
--- a/pkgs/by-name/st/stalwart-mail/package.nix
+++ b/pkgs/by-name/st/stalwart-mail/package.nix
@@ -17,20 +17,19 @@
   callPackage,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage rec {
   pname = "stalwart-mail";
-  version = "0.11.6-unstable-2025-02-04";
+  version = "0.11.7";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "mail-server";
-    # release 0.11.6 broken, see https://github.com/stalwartlabs/mail-server/issues/1150
-    rev = "fa6483b6df57513582425119027bc4fce8f03d65";
-    hash = "sha256-mB3Vm07b+eKDlQ95pmVk14Q7jXTBbV1jTbN+6hcFt0s=";
+    tag = "v${version}";
+    hash = "sha256-pBCj/im5UB7A92LBuLeB6EAHTJEuN62BG5Nkj8qsNNA=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-PHr73GQ/6d5ulJzntSHIilGzdF4Y8Np9jSFa6F2Nwao=";
+  cargoHash = "sha256-B+xsTVsh9QBAybKiJq0Sb7rveOsH05vuCmNQ5t/UZnk=";
 
   nativeBuildInputs = [
     pkg-config
