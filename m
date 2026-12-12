From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gcc-arm-embedded-13: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:44:03 +0000
Message-ID: <601276.patch.285a49632fa0@nixpkgs.nixlore.dev>
In-Reply-To: <601276@nixpkgs.nixlore.dev>
References: <601276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601276/commits/285a49632fa090db29a6a40f1c68692f155e5214
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcc-arm-embedded-13/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gc/gcc-arm-embedded-13/package.nix b/pkgs/by-name/gc/gcc-arm-embedded-13/package.nix
index ce3ab36c637d..1ebc8fb95d56 100644
--- a/pkgs/by-name/gc/gcc-arm-embedded-13/package.nix
+++ b/pkgs/by-name/gc/gcc-arm-embedded-13/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   ncurses5,
   libxcrypt-legacy,
 }:
@@ -37,6 +38,12 @@ stdenv.mkDerivation (finalAttrs: {
     ./info-fix.patch
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebangs of arm-none-eabi-gdb-add-index and the install-tools scripts
+  buildInputs = [ bashNonInteractive ];
+
   dontConfigure = true;
   dontBuild = true;
   dontPatchELF = true;
