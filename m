From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.home-assistant-chip-*: build from source
Date: Wed, 16 Oct 2024 19:17:07 +0000
Message-ID: <348149.rc1803667853@nixpkgs.nixlore.dev>
In-Reply-To: <348149.patch.28706f247930@nixpkgs.nixlore.dev>
References: <348149@nixpkgs.nixlore.dev> <348149.patch.28706f247930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348149#discussion_r1803667853
X-GitHub-Login: leonm1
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

The [chip-wheels build script](https://github.com/home-assistant-libs/chip-wheels/blob/3a29da9a6b9734832177339d620c1ca10e37fb54/.github/workflows/build.yaml#L127) uses "manylinux_2_31". Do you know what the difference between "any" and "manylinux_2_31" is?
