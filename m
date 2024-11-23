From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duti: update to new darwin SDK pattern
Date: Sat, 23 Nov 2024 02:39:41 +0000
Message-ID: <357745.rc1855020327@nixpkgs.nixlore.dev>
In-Reply-To: <357745.rc1854298244@nixpkgs.nixlore.dev>
References: <357745@nixpkgs.nixlore.dev> <357745.rc1854298244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357745#discussion_r1855020327
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/duti/default.nix b/pkgs/os-specific/darwin/duti/default.nix
> @@ -10,15 +16,14 @@ stdenv.mkDerivation rec {
> [...]
> -    # NOTE: this is different than stdenv.hostPlatform.config!
> -    "--host=x86_64-apple-darwin18"
> -  ];
> +  # needed to prevent duti from trying to guess our sdk
> +  # NOTE: this is different than stdenv.hostPlatform.config!
> +  configureFlags =
> +    lib.optionals stdenv.hostPlatform.isAarch64 [ "--host=aarch64-apple-darwin18" ]
> +    ++ lib.optionals stdenv.hostPlatform.isx86_64 [ "--host=x86_64-apple-darwin18" ];

Hmm, that’s very unfortunate, it’s doing some strange and unnecessary stuff. I see two options:

* Pass `--host=${stdenv.hostPlatform.parsed.cpu.name}-apple-darwin20` and put `substituteInPlace Makefile.in --replace-fail '@macosx_arches@' ""` in a `postPatch` phase to work around its suboptimal architecture selection (might be able to get away without the latter part, not sure).

* Add a patch that comments out `DUTI_CHECK_SDK` and `DUTI_CHECK_DEPLOYMENT_TARGET` in `configure.ac` and replaces [all this](https://github.com/moretension/duti/blob/8b5b9a08702d5de6a5bce57fade593fca46e126e/Makefile.in#L17-L20) with just `OPTOPTS=	@OPTOPTS@`. Then we don’t need any configure flags at all and it should just work indefinitely. This is probably the cleaner approach.
