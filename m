From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gcc-arm-embedded-14: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:44:04 +0000
Message-ID: <601276.patch.2babf5551fe2@nixpkgs.nixlore.dev>
In-Reply-To: <601276@nixpkgs.nixlore.dev>
References: <601276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601276/commits/2babf5551fe2f8c95b128af2c0aead0feb39d120
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcc-arm-embedded-14/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gc/gcc-arm-embedded-14/package.nix b/pkgs/by-name/gc/gcc-arm-embedded-14/package.nix
index d065bf82623c..3513266e2725 100644
--- a/pkgs/by-name/gc/gcc-arm-embedded-14/package.nix
+++ b/pkgs/by-name/gc/gcc-arm-embedded-14/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   ncurses6,
   libxcrypt-legacy,
   xz,
@@ -33,6 +34,12 @@ stdenv.mkDerivation (finalAttrs: {
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebangs of the gdb-add-index and install-tools scripts
+  buildInputs = [ bashNonInteractive ];
+
   dontConfigure = true;
   dontBuild = true;
   dontPatchELF = true;
