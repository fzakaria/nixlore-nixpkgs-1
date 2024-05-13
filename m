From: "kpcyrd" <kpcyrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustls-ffi: 0.10.0 -> 0.13.0
Date: Mon, 13 May 2024 21:01:59 +0000
Message-ID: <305391.c2108793972@nixpkgs.nixlore.dev>
In-Reply-To: <305391@nixpkgs.nixlore.dev>
References: <305391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305391#issuecomment-2108793972
X-GitHub-Login: kpcyrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked out this branch, built this derivation and diffed the content to the Arch Linux package for 0.13.0 (since the `curl-rustls` package over there sucessfully uses dynamic linking with `librustls.so`). The overall package structure is very similar (Arch has extra license files but lacks the static `.a` library and also has it's debug symbols detached into a different package):

--- is Arch Linux, +++ is NixOS

```diff
@@ -1,14 +1,9 @@
 drwxrwxrwx   0        0        0        0 1970-01-01 00:00:00.000000 ./
 drwxrwxrwx   0        0        0        0 1970-01-01 00:00:00.000000 ./include/
 -rw-rw-rw-   0        0        0    87309 1970-01-01 00:00:00.000000 ./include/rustls.h
 drwxrwxrwx   0        0        0        0 1970-01-01 00:00:00.000000 ./lib/
+-rw-rw-rw-   0        0        0 14631106 1970-01-01 00:00:00.000000 ./lib/librustls.a
 lrwxrwxrwx   0        0        0        0 1970-01-01 00:00:00.000000 ./lib/librustls.so -> librustls.so.0.13.0
--rwxrwxrwx   0        0        0  1878432 1970-01-01 00:00:00.000000 ./lib/librustls.so.0.13.0
+-rwxrwxrwx   0        0        0  2389432 1970-01-01 00:00:00.000000 ./lib/librustls.so.0.13.0
 drwxrwxrwx   0        0        0        0 1970-01-01 00:00:00.000000 ./lib/pkgconfig/
--rw-rw-rw-   0        0        0      275 1970-01-01 00:00:00.000000 ./lib/pkgconfig/rustls.pc
-drwxrwxrwx   0        0        0        0 1970-01-01 00:00:00.000000 ./share/
-drwxrwxrwx   0        0        0        0 1970-01-01 00:00:00.000000 ./share/licenses/
-drwxrwxrwx   0        0        0        0 1970-01-01 00:00:00.000000 ./share/licenses/librustls/
--rw-rw-rw-   0        0        0    10847 1970-01-01 00:00:00.000000 ./share/licenses/librustls/LICENSE-APACHE
--rw-rw-rw-   0        0        0      781 1970-01-01 00:00:00.000000 ./share/licenses/librustls/LICENSE-ISC
--rw-rw-rw-   0        0        0     1089 1970-01-01 00:00:00.000000 ./share/licenses/librustls/LICENSE-MIT
+-rw-rw-rw-   0        0        0      337 1970-01-01 00:00:00.000000 ./lib/pkgconfig/rustls.pc
```

The `rustls.h` header files are identical, the pkg-config file also seems fine:

```diff
@@ -1,10 +1,10 @@
-prefix=/usr
+prefix=/nix/store/7nlybprdl56qj9i3amalmrrlx59fhc0r-rustls-ffi-0.13.0
 exec_prefix=${prefix}
-libdir=${prefix}/lib
+libdir=${exec_prefix}/lib
 includedir=${prefix}/include
 
 Name: rustls
 Description: Rustls bindings for non-Rust languages
 Version: 0.13.0
 Libs: -L${libdir} -lrustls
 Cflags: -I${includedir}
```

For the binary it's normal to have large differences, in this case most of them are offset changes due to an additional symbol:

![image](https://github.com/NixOS/nixpkgs/assets/7763184/49e45952-e148-48de-ba48-ca914f7ab357)

This is most likely because the Arch Linux package was built with a different rustc Version:

```
├── readelf --wide --decompress --string-dump=.comment {}
│ @@ -1,5 +1,5 @@
│    
│  String dump of section '.comment':
│ -  [     0]  GCC: (GNU) 14.1.1 20240507
│ -  [    1b]  rustc version 1.78.0 (9b00956e5 2024-04-29) (Arch Linux rust 1:1.78.0-1)
│ +  [     0]  GCC: (GNU) 13.2.0
│ +  [    12]  rustc version 1.77.1 (7cf61ebde 2024-03-27) (built from a source tarball)
```

I also found a difference in the Library runpath, but I assume this is related to how NixOS works:

![image](https://github.com/NixOS/nixpkgs/assets/7763184/4af88575-a525-453a-86eb-f69f1187b283)

Overall I think dynamic linking should work fine, I couldn't figure out how to build `curl-rustls` (like which nix-shell command to run) but I'd be happy to give that a try too (I noticed there's `curlWithGnuTls` but no `curlWithRustls`).
