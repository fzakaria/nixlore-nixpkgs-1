From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eza: add patch for broken zsh-completion from upstream pr
Date: Sun, 30 Jun 2024 10:12:37 +0000
Message-ID: <323555.patch.c4f79c0b1bf4@nixpkgs.nixlore.dev>
In-Reply-To: <323555@nixpkgs.nixlore.dev>
References: <323555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323555/commits/c4f79c0b1bf4a86586c01e2c6755359eb8bd3cb4
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ez/eza/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ez/eza/package.nix b/pkgs/by-name/ez/eza/package.nix
index a100139b00c3..6fd06f1ff59d 100644
--- a/pkgs/by-name/ez/eza/package.nix
+++ b/pkgs/by-name/ez/eza/package.nix
@@ -13,6 +13,7 @@
   # once eza upstream gets support for setting up a compatibility symlink for exa, we should change
   # the handling here from postInstall to passing the required argument to the builder.
 , exaAlias ? true
+, fetchpatch
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -26,6 +27,14 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-yhrzjm6agMshdjCkK88aGXd0aM9Uurs1GeAA3w/umqI=";
   };
 
+  patches = [
+    (fetchpatch { # https://github.com/eza-community/eza/pull/1037
+      name = "fix_zsh-completion.diff";
+      url = "https://github.com/eza-community/eza/commit/30d78ba5ce7fd2aabae174bcac106d6b202c6d31.patch";
+      hash = "sha256-AF2NSKF2TIOWloIvHJz7NssTwx1hN9X/Z+s91Qjub+Y=";
+    })
+  ];
+
   cargoHash = "sha256-AJH+fZFaSSgRLIsDu5GVe4d9MI2e4N2DvWZ2JOZx+pM=";
 
   nativeBuildInputs = [ cmake pkg-config installShellFiles pandoc ];
