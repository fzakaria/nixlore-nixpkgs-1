From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix native stdenv build on ppc64
Date: Sat, 12 Jul 2025 11:39:20 +0000
Message-ID: <421280.rc2202544960@nixpkgs.nixlore.dev>
In-Reply-To: <421280.rc2202493069@nixpkgs.nixlore.dev>
References: <421280@nixpkgs.nixlore.dev> <421280.rc2202493069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421280#discussion_r2202544960
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -59,6 +59,10 @@ stdenv.mkDerivation rec {
>      # Heap buffer overflow that's been here since coreutils 7.2 in 2009:
>      # https://www.openwall.com/lists/oss-security/2025/05/27/2
>      ./CVE-2025-5278.patch
> +
> +    # Fixes test-float-h failure on ppc64 with C23
> +    # https://lists.gnu.org/archive/html/bug-gnulib/2025-07/msg00021.html
> +    ./gnulib-float-h-tests-port-to-C23-PowerPC-GCC.patch

I had to modify each of them because

- Sometimes `gnulib` files are all vendored into `gnulib-tests`, sometimes across `lib` and `gnulib-tests`
- The test needs to link against libm now. The way gnulib handles this in their repo is via some autoconf/automake module magic which eventually looks for & adds `-lm` in the generated Makefile. The versions vendored & pre-comfigured into other projects don't seem to use this system AFAICT, so I manually added `-lm` to the Makefile templates. And the hunk from one patch file wouldn't apply when used in another project cus all of them are slightly different, hence one slightly different patch per project.

Want me to add a note about all this in the comments, and add more details to the patch files themselves?
