From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/72] zlib: Fix linker error on freebsd/llvm17
Date: Sun, 17 Mar 2024 07:48:24 +0000
Message-ID: <296581.patch.db51a4846d34@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/db51a4846d3409893384d8e67e94dbe8644cf8f7
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/zlib/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
index 687fb3598444..add9f6a67d34 100644
--- a/pkgs/development/libraries/zlib/default.nix
+++ b/pkgs/development/libraries/zlib/default.nix
@@ -105,6 +105,9 @@ stdenv.mkDerivation (finalAttrs: {
   # to the bootstrap-tools libgcc (as uses to happen on arm/mips)
   env.NIX_CFLAGS_COMPILE = lib.optionalString (!stdenv.hostPlatform.isDarwin) "-static-libgcc";
 
+  # clang17 promotes bad version maps to an error, and zlib doesn't do this right for FreeBSD
+  env.NIX_LDFLAGS = lib.optionalString (stdenv.hostPlatform.isFreeBSD && stdenv.cc.isClang && lib.versionAtLeast stdenv.cc.version "17") "--undefined-version";
+
   # We don't strip on static cross-compilation because of reports that native
   # stripping corrupted the target library; see commit 12e960f5 for the report.
   dontStrip = stdenv.hostPlatform != stdenv.buildPlatform && static;
