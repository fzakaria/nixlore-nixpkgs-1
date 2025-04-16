From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bugstalker: 0.2.2 -> 0.3.0
Date: Wed, 16 Apr 2025 07:27:22 +0000
Message-ID: <399094.patch.e25a1f4f1d9d@nixpkgs.nixlore.dev>
In-Reply-To: <399094@nixpkgs.nixlore.dev>
References: <399094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399094/commits/e25a1f4f1d9dab088570105198cf2cf7aaa15392
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/godzie44/BugStalker/compare/v0.2.2...v0.3.0
---
 pkgs/by-name/bu/bugstalker/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bu/bugstalker/package.nix b/pkgs/by-name/bu/bugstalker/package.nix
index b1393ba65ae9..86135b2abd44 100644
--- a/pkgs/by-name/bu/bugstalker/package.nix
+++ b/pkgs/by-name/bu/bugstalker/package.nix
@@ -6,19 +6,19 @@
   libunwind,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bugstalker";
-  version = "0.2.2";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "godzie44";
     repo = "BugStalker";
-    rev = "v${version}";
-    hash = "sha256-JacRt+zNwL7hdpdh5h9Mxztqi47f5eUbcZyx6ct/5Bc=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-8Iqg2coFsPQY3ws5MEC1LhTu+Z1lXeI3ccjgoBS454o=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-w599KFLbyxFQzxIk6s9obPv804TLreOCMj/eApeSk7A=";
+  cargoHash = "sha256-a5YI6bOo/rsi9hZO1BcVMjJtdrYq2aHqxtlO3F+P+8s=";
 
   buildInputs = [ libunwind ];
 
@@ -35,4 +35,4 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "bs";
     platforms = [ "x86_64-linux" ];
   };
-}
+})
