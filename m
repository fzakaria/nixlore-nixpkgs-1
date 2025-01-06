From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perf: Fix eBPF skeletons for perf trace 6.11+
Date: Mon, 06 Jan 2025 16:40:45 +0000
Message-ID: <369739.rc1904380360@nixpkgs.nixlore.dev>
In-Reply-To: <369739.patch.95474ed28f6a@nixpkgs.nixlore.dev>
References: <369739@nixpkgs.nixlore.dev> <369739.patch.95474ed28f6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369739#discussion_r1904380360
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/perf/default.nix b/pkgs/os-specific/linux/kernel/perf/default.nix
> @@ -117,16 +127,16 @@ stdenv.mkDerivation {
> [...]
>  
> -  hardeningDisable = [
> -    "format"
> -    "zerocallusedregs"
> -  ];
> +  hardeningDisable = [ "format" ];
> +
> +  depsBuildBuild = [ buildPackages.clang ];

I don't think we need this. The entry added to `makeFlags` should be enough.
