From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustc: mark broken for LLVM stdenv
Date: Mon, 20 Jan 2025 07:40:00 +0000
Message-ID: <375267.patch.397e5bb5a79f@nixpkgs.nixlore.dev>
In-Reply-To: <375267@nixpkgs.nixlore.dev>
References: <375267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375267/commits/397e5bb5a79f85c86a4f5dcd3382d205aff3bec3
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/rustc.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index af287fcc9079..d7a1ee625f9c 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -421,5 +421,10 @@ stdenv.mkDerivation (finalAttrs: {
     # If rustc can't target a platform, we also can't build rustc for
     # that platform.
     badPlatforms = rustc.badTargetPlatforms;
+    # Builds, but can't actually compile anything
+    # https://github.com/NixOS/nixpkgs/issues/311930
+    # https://github.com/rust-lang/rust/issues/55120
+    # https://github.com/rust-lang/rust/issues/82521
+    broken = stdenv.hostPlatform.useLLVM;
   };
 })
