From: "myypo" <nikirsmcgl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] postgres-lsp: modernize
Date: Wed, 02 Apr 2025 19:39:36 +0000
Message-ID: <395576.patch.5add3c51c3e3@nixpkgs.nixlore.dev>
In-Reply-To: <395576@nixpkgs.nixlore.dev>
References: <395576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395576/commits/5add3c51c3e34d319c376b0a1c9b3f28cfbe4187
X-GitHub-Login: myypo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postgres-lsp/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/po/postgres-lsp/package.nix b/pkgs/by-name/po/postgres-lsp/package.nix
index 538ba40addef..29603e99439a 100644
--- a/pkgs/by-name/po/postgres-lsp/package.nix
+++ b/pkgs/by-name/po/postgres-lsp/package.nix
@@ -4,8 +4,7 @@
   fetchFromGitHub,
   protobuf,
 }:
-
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "postgres-lsp";
   version = "0-unstable-2024-03-24";
 
@@ -26,15 +25,15 @@ rustPlatform.buildRustPackage rec {
   ];
 
   cargoBuildFlags = [ "-p=postgres_lsp" ];
-  cargoTestFlags = cargoBuildFlags;
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
 
   RUSTC_BOOTSTRAP = 1; # We need rust unstable features
 
-  meta = with lib; {
+  meta = {
     description = "Language Server for Postgres";
     homepage = "https://github.com/supabase/postgres_lsp";
-    license = licenses.mit;
-    maintainers = with maintainers; [ figsoda ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ figsoda ];
     mainProgram = "postgres_lsp";
   };
-}
+})
