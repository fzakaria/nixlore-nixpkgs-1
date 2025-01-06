From: "krzysiek4321" <krzysiek4321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perf: Fix eBPF skeletons for perf trace 6.11+
Date: Mon, 06 Jan 2025 12:21:58 +0000
Message-ID: <369739.rc1904087422@nixpkgs.nixlore.dev>
In-Reply-To: <369739.rc1903306893@nixpkgs.nixlore.dev>
References: <369739@nixpkgs.nixlore.dev> <369739.rc1903306893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369739#discussion_r1904087422
X-GitHub-Login: krzysiek4321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/perf/default.nix b/pkgs/os-specific/linux/kernel/perf/default.nix
> @@ -119,7 +123,10 @@ stdenv.mkDerivation {
>      ++ lib.optional (!withZstd) "NO_LIBZSTD=1"
>      ++ lib.optional (!withLibcap) "NO_LIBCAP=1";
>  
> -  hardeningDisable = [ "format" ];
> +  hardeningDisable = [
> +    "format"
> +    "zerocallusedregs"

Thanks for the feedback. Before I squash the commits let me know if the change in the new commit is what you had in mind.

I'd like to ask you why you chose to use _buildPackages.clang_ instead of _clang_? After reading some [nixpkgs documentation](https://nixos.org/manual/nixpkgs/unstable/#sec-darwin-legacy-cross-compilation) my guess is that clang is used during build time to generate bpf code, which is not host-architecture specific as it's going to be sent to the kernel and JIT-compiled. 

I'm also thinking about reducing warnings related to this pr.

- Removing _stackprotector_ from `NIX_HARDENING_ENABLE` for clang.

- Warning about unused arguement _--gcc-toolchain_. I managed to remove that with `clang.override { gccForLibs=null; }`, but I'm not familiar enough with the ecosystem to know if it's a good idea and how to combine it idiomatically with clang-bpf.

- Unknown warning options _bool-compare_, _stringop-truncation_ which come from `env.NIX_CFLAGS_COMPILE`. Don't know yet how to remove them only for clang. Options are set in [cc-wrapper.sh](https://github.com/NixOS/nixpkgs/blob/19ab97dfada0904de0ff1329d93f6bbadf8269f3/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L180)


I've found [this issue](https://github.com/NixOS/nixpkgs/issues/176128) touching on the subject of using clang for compiling bpf code. Perhaps in the future the community can find a more general solution.

I think I'll remove mentioning of builtin tests in this pull request / final commit as I found some of them unreliable and investigating and fixing them is in my opinion too much for this pr.
