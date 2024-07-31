From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hurl: fix build with Rust 1.79
Date: Wed, 31 Jul 2024 07:38:00 +0000
Message-ID: <331221.patch.9947f732001f@nixpkgs.nixlore.dev>
In-Reply-To: <331221@nixpkgs.nixlore.dev>
References: <331221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331221/commits/9947f732001f346225ca7fe98532cac21a8439ac
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hurl/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/hu/hurl/package.nix b/pkgs/by-name/hu/hurl/package.nix
index bb40d40896a7..b758e779705f 100644
--- a/pkgs/by-name/hu/hurl/package.nix
+++ b/pkgs/by-name/hu/hurl/package.nix
@@ -1,6 +1,7 @@
 { lib
 , rustPlatform
 , fetchFromGitHub
+, fetchpatch
 , pkg-config
 , installShellFiles
 , libxml2
@@ -22,6 +23,16 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-dY00xcMnOCWhdRzC+3mTHSIqeYEPUDBJeYd/GiLM/38=";
 
+  patches = [
+    # Fix for rust 1.79, see https://github.com/Orange-OpenSource/hurl/issues/3057
+    # We should be able to remove this at the next hurl version bump
+    (fetchpatch {
+      name = "hurl-fix-rust-1.79";
+      url = "https://github.com/Orange-OpenSource/hurl/commit/d51c275fc63d1ee5bbdc6fc70279ec8dae86a9c1.patch";
+      hash = "sha256-peA4Zq5J8ynL7trvydQ3ZqyHpJWrRmJeFeMKH9XT2n4=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     installShellFiles
