From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Upgrade openwrt packages
Date: Thu, 07 Dec 2023 02:27:31 +0000
Message-ID: <270761.rc1418232211@nixpkgs.nixlore.dev>
In-Reply-To: <270761.rc1418196405@nixpkgs.nixlore.dev>
References: <270761@nixpkgs.nixlore.dev> <270761.rc1418196405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270761#discussion_r1418232211
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netifd/default.nix b/pkgs/tools/networking/netifd/default.nix
> @@ -1,17 +1,49 @@
> [...]
> +    uci
> +    ubus
> +    json_c
> +    udebug
> +  ];
> +
> +  nativeBuildInputs = [
> +    libnl.dev

Quoth [the manual](https://nixos.org/manual/nixpkgs/unstable/#ssec-stdenv-dependencies-overview):
> Add dependencies to nativeBuildInputs if they are executed during the build:
> - those which are needed on $PATH during the build, for example cmake and pkg-config
> - [setup hooks](https://nixos.org/manual/nixpkgs/unstable/#ssec-setup-hooks), for example [makeWrapper](https://nixos.org/manual/nixpkgs/unstable/#fun-makeWrapper)
> - interpreters needed by [patchShebangs](https://nixos.org/manual/nixpkgs/unstable/#patch-shebangs.sh) for build scripts (with the --build flag), which can be the case for e.g. perl

It's not *executed* during the build, so it shouldn't be a version of `libnl.dev` built for the builder's native platform.
As-is, attempts at cross compiling `netifd` would likely fail because the header and pkg-config files are for the wrong architecture... and so will the compiled shared objects for `libnl` found by pkg-config.

Side note: `libnl.out` is a propagated build input of `libnl.dev` (because the `.pc` files give the path to the `.so`s) so you don't need both in `buildInputs`.
