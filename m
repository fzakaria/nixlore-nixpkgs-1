From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tint2: fix build
Date: Tue, 04 Mar 2025 11:26:05 +0000
Message-ID: <386987.patch.b560cfb45652@nixpkgs.nixlore.dev>
In-Reply-To: <386987@nixpkgs.nixlore.dev>
References: <386987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386987/commits/b560cfb45652bbcb29181a0053c17f5255fc851e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently this subproject was missing an explicit dependency on libm

Fixes

```
> /nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: CMakeFiles/tint2conf.dir/__/util/common.c.o: undefined reference to symbol 'log10@@GLIBC_2.2.5'
> /nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: /nix/store/6q2mknq81cyscjmkv72fpcsvan56qhmg-glibc-2.40-66/lib/libm.so.6: error adding symbols: DSO missing from command line
> collect2: error: ld returned 1 exit status
```
---
 pkgs/by-name/ti/tint2/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ti/tint2/package.nix b/pkgs/by-name/ti/tint2/package.nix
index 1c55cb009fe6..af215d59c430 100644
--- a/pkgs/by-name/ti/tint2/package.nix
+++ b/pkgs/by-name/ti/tint2/package.nix
@@ -78,6 +78,10 @@ stdenv.mkDerivation rec {
   ];
 
   postPatch = ''
+    # Add missing dependency on libm
+    substituteInPlace src/tint2conf/CMakeLists.txt \
+      --replace-fail "RSVG_LIBRARIES} )" "RSVG_LIBRARIES} m)"
+
     for f in ./src/launcher/apps-common.c \
              ./src/launcher/icon-theme-common.c
     do
