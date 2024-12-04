From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ripasso-cursive: add update script
Date: Wed, 04 Dec 2024 12:04:13 +0000
Message-ID: <361736.patch.bba37efe584e@nixpkgs.nixlore.dev>
In-Reply-To: <361736@nixpkgs.nixlore.dev>
References: <361736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361736/commits/bba37efe584e545396a4e56fa6a32a32691af254
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ripasso-cursive/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ri/ripasso-cursive/package.nix b/pkgs/by-name/ri/ripasso-cursive/package.nix
index fa75bd01726f..151a909de23d 100644
--- a/pkgs/by-name/ri/ripasso-cursive/package.nix
+++ b/pkgs/by-name/ri/ripasso-cursive/package.nix
@@ -14,6 +14,8 @@
   nettle,
   openssl,
   xorg,
+
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -59,6 +61,10 @@ rustPlatform.buildRustPackage rec {
     installManPage target/man-page/cursive/ripasso-cursive.1
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Simple password manager written in Rust";
     mainProgram = "ripasso-cursive";
