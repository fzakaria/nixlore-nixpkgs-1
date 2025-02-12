From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] boehmgc: hack in __data_start symbol
Date: Wed, 12 Feb 2025 22:19:23 +0000
Message-ID: <381569.patch.c9a8d8a4152b@nixpkgs.nixlore.dev>
In-Reply-To: <381569@nixpkgs.nixlore.dev>
References: <381569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381569/commits/c9a8d8a4152be9b265b7860a92101d93394e8ee2
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenBSD's vendored lld includes patches to inject this extra symbol. We
don't do that, so use a linker script.
---
 pkgs/by-name/bo/boehmgc/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/bo/boehmgc/package.nix b/pkgs/by-name/bo/boehmgc/package.nix
index e950ad42f9a3..dbd575ea4b6b 100644
--- a/pkgs/by-name/bo/boehmgc/package.nix
+++ b/pkgs/by-name/bo/boehmgc/package.nix
@@ -54,6 +54,13 @@ stdenv.mkDerivation (finalAttrs: {
     "CFLAGS_EXTRA=-DNO_SOFT_VDB"
   ];
 
+  # OpenBSD patches lld (!!!!) to inject this symbol into every linker invocation.
+  # We are obviously not doing that.
+  postConfigure = lib.optionalString stdenv.hostPlatform.isOpenBSD ''
+    echo >$TMP/openbsd.ldscript "__data_start = ADDR(.data);"
+    export NIX_LDFLAGS="$NIX_LDFLAGS -T $TMP/openbsd.ldscript"
+  '';
+
   # `gctest` fails under x86_64 emulation on aarch64-darwin
   # and also on aarch64-linux (qemu-user)
   doCheck =
