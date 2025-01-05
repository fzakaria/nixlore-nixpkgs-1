From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perf: Fix eBPF skeletons for perf trace 6.11+
Date: Sun, 05 Jan 2025 16:58:59 +0000
Message-ID: <369739.rc1903306893@nixpkgs.nixlore.dev>
In-Reply-To: <369739.patch.95474ed28f6a@nixpkgs.nixlore.dev>
References: <369739@nixpkgs.nixlore.dev> <369739.patch.95474ed28f6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369739#discussion_r1903306893
X-GitHub-Login: tobim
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

I'm not comfortable with softening all of the package when it is only needed as a workaround for `clang --target bpf`. Let's add an extra wrapper and add `"CLANG=${clang-bpf}"` to `makeFlags` instead.
```
  # The cc-wrapper adds `-fzero-call-used-regs` as part of the default
  # hardening to the compiler command line, but clang aborts with an error when
  # that is used together with a target arch that is not x86 or x86_64.
  # This wrapper works around that issue by instructing the machinery to not
  # add that flag for those particular invocations.
  clang-bpf = writeShellScript "clang-bpf" ''
    NIX_HARDENING_ENABLE=''${NIX_HARDENING_ENABLE/zerocallusedregs/}
    exec ${lib.getExe buildPackages.clang} "$@"
  '';
```
