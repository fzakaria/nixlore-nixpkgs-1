From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koto-ls: use finalAttrs pattern
Date: Sat, 22 Feb 2025 10:40:27 +0000
Message-ID: <384203.patch.1ce46da0d257@nixpkgs.nixlore.dev>
In-Reply-To: <384203@nixpkgs.nixlore.dev>
References: <384203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384203/commits/1ce46da0d25768ef79c194860afdac2028d24bce
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koto-ls/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ko/koto-ls/package.nix b/pkgs/by-name/ko/koto-ls/package.nix
index 2abc348d1f3d..4125658fe209 100644
--- a/pkgs/by-name/ko/koto-ls/package.nix
+++ b/pkgs/by-name/ko/koto-ls/package.nix
@@ -5,14 +5,14 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "koto-ls";
   version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "koto-lang";
     repo = "koto-ls";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-6a8xckgpz2/Eb0mQ3ZUL7ywmHA69RMXar/55LUu1UWk=";
   };
 
@@ -24,9 +24,9 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Language server for Koto";
     homepage = "https://github.com/koto-lang/koto-ls";
-    changelog = "https://github.com/koto-lang/koto-ls/releases/tag/v${version}";
+    changelog = "https://github.com/koto-lang/koto-ls/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ defelo ];
     mainProgram = "koto-ls";
   };
-}
+})
