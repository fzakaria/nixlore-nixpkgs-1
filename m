From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.home-assistant-chip-*: build from source
Date: Sat, 19 Oct 2024 20:15:47 +0000
Message-ID: <348149.rc1807470844@nixpkgs.nixlore.dev>
In-Reply-To: <348149.rc1803667853@nixpkgs.nixlore.dev>
References: <348149@nixpkgs.nixlore.dev> <348149.rc1803667853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348149#discussion_r1807470844
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
> @@ -0,0 +1,305 @@
> [...]
> +        ''chip_crypto="boringssl"''
> +        ''enable_rtti=true''
> +        ''chip_config_memory_debug_checks=false''
> +        ''chip_config_memory_debug_dmalloc=false''
> +        ''chip_mdns="minimal"''
> +        ''chip_minmdns_default_policy="libnl"''
> +        ''chip_python_version="${lib.versions.majorMinor python3.version}"''
> +        ''chip_python_platform_tag="any"''

First of all, the purpose of this tag is to download the correct precompiled wheel from a repository. Since nixpkgs automatically picks the right wheel without consulting this tag, it can be anything, I decided to use `any` because manylinux_2_31 is not correct on musl, or weird platforms.
