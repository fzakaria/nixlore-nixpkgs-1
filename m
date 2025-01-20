From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustc: mark broken for LLVM stdenv
Date: Mon, 20 Jan 2025 08:45:37 +0000
Message-ID: <375284.patch.84c078d5f9af@nixpkgs.nixlore.dev>
In-Reply-To: <375284@nixpkgs.nixlore.dev>
References: <375284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375284/commits/84c078d5f9afbd2cb40019d3e0bac57a30fd04fa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 397e5bb5a79f85c86a4f5dcd3382d205aff3bec3)
---
 pkgs/development/compilers/rust/rustc.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 2641755a86d4..8ddcd9130d2c 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -415,5 +415,10 @@ stdenv.mkDerivation (finalAttrs: {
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
