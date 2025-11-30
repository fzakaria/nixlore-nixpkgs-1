From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gccNGPackages: init
Date: Sun, 30 Nov 2025 06:41:28 +0000
Message-ID: <414299.rc2573464021@nixpkgs.nixlore.dev>
In-Reply-To: <414299.rc2573260397@nixpkgs.nixlore.dev>
References: <414299@nixpkgs.nixlore.dev> <414299.rc2573260397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414299#discussion_r2573464021
X-GitHub-Login: trofi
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

(I don't know anything about `gccNGPackages`). `gcc` uses `lbasename()` from local `libiberty.a` in a few places. Might work here as is.

I wonder why you need `libssp`. Just to make sure it builds? Otherwise `musl` should use it's facility to implement `ssp` primitives: https://gcc.gnu.org/git/?p=gcc.git;a=blob;f=gcc/configure.ac;h=b6d9608d5994f559fe7b1ccd1deb86a530195615;hb=HEAD#l6949

```
        *-*-musl*)
          # All versions of musl provide stack protector
          gcc_cv_libc_provides_ssp=yes;;
```

But there are probably some target-specific caveats like 32-bit `x86`, 32-bit `ppc` and `mips`.
