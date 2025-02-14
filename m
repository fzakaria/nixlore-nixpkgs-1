From: "meator" <meator.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hxtools: fix shebangs
Date: Fri, 14 Feb 2025 12:00:02 +0000
Message-ID: <382023.patch.1a67a646df6a@nixpkgs.nixlore.dev>
In-Reply-To: <382023@nixpkgs.nixlore.dev>
References: <382023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382023/commits/1a67a646df6a56b6aac82f3d247be2954fc50c2e
X-GitHub-Login: meator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hx/hxtools/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/hx/hxtools/package.nix b/pkgs/by-name/hx/hxtools/package.nix
index c2a560f87494..cbb1950674b3 100644
--- a/pkgs/by-name/hx/hxtools/package.nix
+++ b/pkgs/by-name/hx/hxtools/package.nix
@@ -5,6 +5,8 @@
   pkg-config,
   zstd,
   libHX,
+  perl,
+  bash,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,6 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    # Perl and Bash are pulled to make patchShebangs work.
+    perl
+    bash
     libHX
   ];
 
