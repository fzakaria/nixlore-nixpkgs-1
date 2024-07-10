From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: Fix pkg-config file
Date: Wed, 10 Jul 2024 19:54:52 +0000
Message-ID: <326156.r2170070132@nixpkgs.nixlore.dev>
In-Reply-To: <326156@nixpkgs.nixlore.dev>
References: <326156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326156#pullrequestreview-2170070132
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good.

Diff is:
```diff
--- before-dev/lib/pkgconfig/libarchive.pc	1970-01-01 01:00:01.000000000 +0100
+++ after-dev/lib/pkgconfig/libarchive.pc	1970-01-01 01:00:01.000000000 +0100
@@ -1,7 +1,7 @@
-prefix=/nix/store/1dwxb6bkh19xsb9rnk21lscrj5igzhj8-libarchive-static-x86_64-unknown-linux-musl-3.7.4
+prefix=/nix/store/dzaq49sm809fw84chvr7n225mfngcbrc-libarchive-static-x86_64-unknown-linux-musl-3.7.4
 exec_prefix=${prefix}
-libdir=/nix/store/11scb5xdi31dkssnqdh9ynwmlljj9cd8-libarchive-static-x86_64-unknown-linux-musl-3.7.4-lib/lib
-includedir=/nix/store/3y9lkf4rrffszl8ng2fwnn6gajbhib9a-libarchive-static-x86_64-unknown-linux-musl-3.7.4-dev/include
+libdir=/nix/store/pb53hv2193w7088bpd4w1ql5l75d4db4-libarchive-static-x86_64-unknown-linux-musl-3.7.4-lib/lib
+includedir=/nix/store/151dxrzz0c5gzagg30rnghnrvsfk8qnv-libarchive-static-x86_64-unknown-linux-musl-3.7.4-dev/include
 
 Name: libarchive
 Description: library that can create and read several streaming archive formats
@@ -10,4 +10,4 @@
 Cflags.private: -DLIBARCHIVE_STATIC
 Libs: -L${libdir} -larchive
 Libs.private: -lcrypto -lacl -llzma -lzstd -lbz2 -lz  -L/nix/store/5bhg2zlf8m9j2k5fmphvqhnnbq31m1qr-zlib-static-x86_64-unknown-linux-musl-1.3.1/lib -L/nix/store/d026i8bsh5nml5rd8qvxv8l9gyg3af11-libxml2-static-x86_64-unknown-linux-musl-2.12.7/lib -lxml2 -lm -lz
-Requires.private: libcrypto
+Requires.private: zlib liblz4 libzstd liblzma libxml-2.0 libcrypto
```

Reviewed-by: tobim <tobim@users.noreply.github.com>
