From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deputy: use finalAttrs
Date: Sun, 22 Jun 2025 14:02:42 +0000
Message-ID: <418998.patch.dcacba484d1e@nixpkgs.nixlore.dev>
In-Reply-To: <418998@nixpkgs.nixlore.dev>
References: <418998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418998/commits/dcacba484d1e5b36a9166329258a860a2c62b24e
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deputy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/de/deputy/package.nix b/pkgs/by-name/de/deputy/package.nix
index 1cb6c3bd092c..c9ceffdff9b5 100644
--- a/pkgs/by-name/de/deputy/package.nix
+++ b/pkgs/by-name/de/deputy/package.nix
@@ -6,14 +6,14 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "deputy";
   version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "filiptibell";
     repo = "deputy";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-dTCikfHqfSVb1F6LYrLqFAEufD6dPgAi6F65yPlCO18=";
   };
 
@@ -29,9 +29,9 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Language server for tools and package managers";
     homepage = "https://github.com/filiptibell/deputy";
-    changelog = "https://github.com/filiptibell/deputy/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/filiptibell/deputy/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ niklaskorz ];
     mainProgram = "deputy";
   };
-}
+})
