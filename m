From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gccNGPackages: init
Date: Sun, 30 Nov 2025 00:07:51 +0000
Message-ID: <414299.rc2573260397@nixpkgs.nixlore.dev>
In-Reply-To: <414299.patch.e51bc1ab23bb@nixpkgs.nixlore.dev>
References: <414299@nixpkgs.nixlore.dev> <414299.patch.e51bc1ab23bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414299#discussion_r2573260397
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/ng/15/gcc/fix-collect2-paths.diff b/pkgs/development/compilers/gcc/ng/15/gcc/fix-collect2-paths.diff
> @@ -0,0 +1,315 @@
> [...]
> ++        p = find_a_file (&path, c_file_name, X_OK);
> ++    }
> ++
> ++  if (p)
> ++    c_file_name = p;
> ++
> ++  if (c_file_name) {
> ++    is_cross_compiler = strncmp(basename(c_file_name), target_machine, strlen(target_machine)) == 0;

Uh oh - there is issues here!

for one, `basename` requires `#include <libgen.h>`. On glibc, you are lucky and this is implicitly already included. On musl, well, its completely broken.

According to the manpage:
```
basename(3)                                                  Library Functions Manual                                                  basename(3)

NAME
       basename, dirname - parse pathname components

LIBRARY
       Standard C library (libc, -lc)

SYNOPSIS
       #include <libgen.h>

       char *dirname(char *path);
       char *basename(char *path);
```
Another issue:
https://github.com/gcc-mirror/gcc/blob/1b306039ac49f8ad91ca71d3de3150a3c9fa792a/gcc/collect2.cc#L221
```C
const char *c_file_name;		/* pathname of gcc */
```
`c_file_name` is const, meaning you can't just call `basename` and expect things to work. Ordinarily i would suggest just adding a `strdup`, but turns out `strdup` is poisoned here.

As it stands, `pkgsMusl.gccNGPackages_15.libssp` (what i actually wanted to build) is broken indirectly, i suspect `pkgsMusl.gccNGPackages_15.gccNoLibgcc` is the attrpath to the smallest reproducer.
