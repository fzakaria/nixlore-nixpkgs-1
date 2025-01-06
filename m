From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perf: Fix eBPF skeletons for perf trace 6.11+
Date: Mon, 06 Jan 2025 16:43:55 +0000
Message-ID: <369739.rc1904384120@nixpkgs.nixlore.dev>
In-Reply-To: <369739.rc1903306893@nixpkgs.nixlore.dev>
References: <369739@nixpkgs.nixlore.dev> <369739.rc1903306893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369739#discussion_r1904384120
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

> I'd like to ask you why you chose to use `buildPackages.clang` instead of `clang`?

Afaik using only `clang` would pick a package for the `hostPlatform` by default. This would break when we cross compile from one arch to another, using `buildPackages.clang` explicilty avoids that issue.

> I'm also thinking about reducing warnings related to this pr.

This is not really needed, as it won't affect the derivation outputs.
What you could add is a `patch` or `postPatch` to remove the `2>/dev/null` from the feature detection macro.

> I've found https://github.com/NixOS/nixpkgs/issues/176128 touching on the subject of using clang for compiling bpf code. Perhaps in the future the community can find a more general solution.

I didn't know about that issue. The approach in https://github.com/martinetd/nixpkgs/commit/dac8f6ebbf6a9aee7271b9162eee47f009fffb42 should also work for `zerocallusedregs`. But a PR for that would have to go through staging.
