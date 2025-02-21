From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freebsd.libthr: don't leave dangling symlink in static configuration
Date: Fri, 21 Feb 2025 19:04:39 +0000
Message-ID: <384013.patch.a3dc5ee345a1@nixpkgs.nixlore.dev>
In-Reply-To: <384013@nixpkgs.nixlore.dev>
References: <384013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384013/commits/a3dc5ee345a10248fca1272860b447ce6a9b8ef0
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/libthr.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libthr.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libthr.nix
index 15d2358da990..65ce4534fe4a 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libthr.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libthr.nix
@@ -1,4 +1,6 @@
 {
+  lib,
+  stdenv,
   mkDerivation,
   libcMinimal,
   include,
@@ -33,5 +35,9 @@ mkDerivation {
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -B${csu}/lib"
   '';
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isStatic ''
+    rm $out/lib/libpthread.so
+  '';
+
   env.MK_TESTS = "no";
 }
