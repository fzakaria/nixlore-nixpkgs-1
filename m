From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/34] committed: use `finalAttrs` pattern
Date: Tue, 13 May 2025 06:13:40 +0000
Message-ID: <406679.patch.886a9bbd1628@nixpkgs.nixlore.dev>
In-Reply-To: <406679@nixpkgs.nixlore.dev>
References: <406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406679/commits/886a9bbd1628323e00c940e88c73ff6a7aabb30c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/committed/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/co/committed/package.nix b/pkgs/by-name/co/committed/package.nix
index f2bfd15de853..ed544ec4a9bb 100644
--- a/pkgs/by-name/co/committed/package.nix
+++ b/pkgs/by-name/co/committed/package.nix
@@ -10,17 +10,14 @@
   writableTmpDirAsHomeHook,
   libz,
 }:
-let
-  version = "1.1.5";
-in
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "committed";
-  inherit version;
+  version = "1.1.5";
 
   src = fetchFromGitHub {
     owner = "crate-ci";
     repo = "committed";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-puv64/btSEkxGNhGGkh2A08gI+EIHWjC+s+QQDKj/ZQ=";
   };
 
@@ -51,7 +48,7 @@ rustPlatform.buildRustPackage {
 
   meta = {
     homepage = "https://github.com/crate-ci/committed";
-    changelog = "https://github.com/crate-ci/committed/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/crate-ci/committed/blob/v${finalAttrs.version}/CHANGELOG.md";
     description = "Nitpicking commit history since beabf39";
     mainProgram = "committed";
     license = [
@@ -60,4 +57,4 @@ rustPlatform.buildRustPackage {
     ];
     maintainers = [ lib.maintainers.pigeonf ];
   };
-}
+})
