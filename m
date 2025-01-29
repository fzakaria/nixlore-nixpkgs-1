From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vboot_reference: remove irrelevant cflags
Date: Wed, 29 Jan 2025 01:28:26 +0000
Message-ID: <377663.patch.c61d94fdee7a@nixpkgs.nixlore.dev>
In-Reply-To: <377663@nixpkgs.nixlore.dev>
References: <377663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377663/commits/c61d94fdee7a299a3f5e81acc679f8bcdd5b6224
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing these manually applied cflags do not result in build failures.
---
 pkgs/by-name/vb/vboot_reference/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/vb/vboot_reference/package.nix b/pkgs/by-name/vb/vboot_reference/package.nix
index f3d43c78fd66..73fe56651421 100644
--- a/pkgs/by-name/vb/vboot_reference/package.nix
+++ b/pkgs/by-name/vb/vboot_reference/package.nix
@@ -29,13 +29,6 @@ stdenv.mkDerivation {
 
   enableParallelBuilding = true;
 
-  env.NIX_CFLAGS_COMPILE = toString [
-    # This apparently doesn't work as expected:
-    #  - https://chromium.googlesource.com/chromiumos/platform/vboot_reference/+/refs/heads/release-R135-16209.B/Makefile#493
-    # Let's apply the same flag manually.
-    "-Wno-error=deprecated-declarations"
-  ];
-
   postPatch = ''
     substituteInPlace Makefile \
       --replace "ar qc" '${stdenv.cc.bintools.targetPrefix}ar qc'
