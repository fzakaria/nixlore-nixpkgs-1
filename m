From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] mdbook-yml-header: add update script
Date: Sun, 11 Aug 2024 16:10:34 +0000
Message-ID: <333939.patch.ae129da1eaea@nixpkgs.nixlore.dev>
In-Reply-To: <333939@nixpkgs.nixlore.dev>
References: <333939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333939/commits/ae129da1eaeacfebb5dd9d5d0d72b0f7ec3a4ebe
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-yml-header/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/md/mdbook-yml-header/package.nix b/pkgs/by-name/md/mdbook-yml-header/package.nix
index 58d09cbf29ac..114c2ff7647e 100644
--- a/pkgs/by-name/md/mdbook-yml-header/package.nix
+++ b/pkgs/by-name/md/mdbook-yml-header/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchCrate,
+  nix-update-script,
 }:
 
 let
@@ -18,6 +19,8 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-cn+R36koBSEp+wKtCQJK/L+mxeb8sHkZu8kWYRigIvw=";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "MdBook preprocessor for removing yml header within --- (front-matter)";
     homepage = "https://github.com/dvogt23/mdbook-yml-header";
