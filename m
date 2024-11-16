From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/67] rpm: fixup gpg path
Date: Sat, 16 Nov 2024 08:51:44 +0000
Message-ID: <356406.patch.91664c8fb3b4@nixpkgs.nixlore.dev>
In-Reply-To: <356406@nixpkgs.nixlore.dev>
References: <356406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356406/commits/91664c8fb3b4b0f0fc559d48ad685e26cdc1f0df
X-GitHub-Login: danielrolls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When invoking `rpmsign` to sign packages, rpmsign will invoke
`/usr/bin/gpg2` which may not exist.

This is because the path to gpg is looked up during the configure phase,
and it's then placed in the `$out/lib/rpm/macros` file. Those macros are
read at runtime.

```
$ grep __gpg result/lib/rpm/macros
%__gpg			/usr/bin/gpg2
```

By providing gpg at build time, we make sure rpm will use a correct path
for gpg.
---
 pkgs/tools/package-management/rpm/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
index c42bcca20c90..e013e82fc08e 100644
--- a/pkgs/tools/package-management/rpm/default.nix
+++ b/pkgs/tools/package-management/rpm/default.nix
@@ -26,6 +26,7 @@
 , libcap
 , apple-sdk_13
 , darwinMinVersionHook
+, gnupg
 }:
 
 stdenv.mkDerivation rec {
@@ -60,7 +61,7 @@ stdenv.mkDerivation rec {
   separateDebugInfo = true;
 
   nativeBuildInputs = [ autoreconfHook pkg-config pandoc ];
-  buildInputs = [ cpio zlib zstd bzip2 file libarchive libgcrypt nspr nss db xz python lua sqlite ]
+  buildInputs = [ cpio zlib zstd bzip2 file libarchive libgcrypt nspr nss db xz python lua sqlite gnupg ]
     ++ lib.optional stdenv.cc.isClang llvmPackages.openmp
     ++ lib.optional stdenv.hostPlatform.isLinux libcap
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_13 (darwinMinVersionHook "13.0") ];
