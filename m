From: "annalee" <150648636+a-n-n-a-l-e-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freshBootstrapTools: llvmPackages_11 -> llvmPackages_16
Date: Thu, 15 Feb 2024 07:42:19 +0000
Message-ID: <288977.patch.4176f0f77706@nixpkgs.nixlore.dev>
In-Reply-To: <288977@nixpkgs.nixlore.dev>
References: <288977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288977/commits/4176f0f77706d0b5d799870e83caf08ed6085c51
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove llvmPackages_11 reference in preparation to drop LLVM11
---
 pkgs/stdenv/darwin/make-bootstrap-tools.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
index 384567739d0e..891647816f69 100644
--- a/pkgs/stdenv/darwin/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
@@ -4,18 +4,18 @@
 # mismatching versions.
 #
 # The llvmPackages that we take things (clang, libc++ and such) from
-# is specified explicitly to be llvmPackages_11 to keep the
+# is specified explicitly to be llvmPackages_16 to keep the
 # bootstrap-tools stable.  However, tools like otool,
 # install_name_tool and strip are taken straight from stdenv.cc,
 # which, after the bump, is a different LLVM version altogether.
 #
-# The original intent was that bootstrap-tools specified LLVM 11
+# The original intent was that bootstrap-tools specified LLVM 16
 # exhaustively but it didn't. That should be rectified with this
-# PR. As to why stick with 11? That's just to keep the
+# PR. As to why stick with 16? That's just to keep the
 # bootstrap-tools unchanged.
 #
 # https://github.com/NixOS/nixpkgs/pull/267058/files#r1390889848
-, overlays ? [(self: super: { llvmPackages = super.llvmPackages_11; })]
+, overlays ? [(self: super: { llvmPackages = super.llvmPackages_16; })]
 , crossSystem ? null
 , bootstrapFiles ? null
 }:
