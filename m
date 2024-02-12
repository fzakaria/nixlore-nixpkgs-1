From: "Kai Harries" <kai.harries@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] llama-cpp: assert that only one of the *Support arguments is true
Date: Mon, 12 Feb 2024 04:56:52 +0000
Message-ID: <288206.patch.3d35a3a94a4a@nixpkgs.nixlore.dev>
In-Reply-To: <288206@nixpkgs.nixlore.dev>
References: <288206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288206/commits/3d35a3a94a4a09d1a9ede1a029a46a9c3b0f3571
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When experimenting with llama-cpp I experienced a mysterious build
error that in the end I tracked down to me setting openclSupport and
openblasSupport to true.  To prevent others from this mistake add an
assert that complains if more than one of the arguments openclSupport,
openblasSupport and rocmSupport is set to true.

(cherry picked from commit ded8563fb360bf5c7b1283236cfaef1772903ee9)
---
 pkgs/by-name/ll/llama-cpp/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 6795d22e9782..a5b44e83a80b 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -22,6 +22,10 @@
 , pkg-config
 }:
 
+assert lib.assertMsg
+  (lib.count lib.id [openclSupport openblasSupport rocmSupport] == 1)
+  "llama-cpp: exactly one  of openclSupport, openblasSupport and rocmSupport should be enabled";
+
 let
   cudatoolkit_joined = symlinkJoin {
     name = "${cudaPackages.cudatoolkit.name}-merged";
