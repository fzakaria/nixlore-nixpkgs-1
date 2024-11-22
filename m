From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duti: update to new darwin SDK pattern
Date: Fri, 22 Nov 2024 17:01:56 +0000
Message-ID: <357745.rc1854298244@nixpkgs.nixlore.dev>
In-Reply-To: <357745.patch.ed8e72640cb2@nixpkgs.nixlore.dev>
References: <357745@nixpkgs.nixlore.dev> <357745.patch.ed8e72640cb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357745#discussion_r1854298244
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

Looking at https://github.com/moretension/duti/blob/8b5b9a08702d5de6a5bce57fade593fca46e126e/aclocal.m4, we do actually still need to work around their outdated SDK checks, but we should do it a little differently.

I suggest:

```nix
  preConfigure = ''
    configureFlagsArray+=(
      "--with-macosx-sdk=$SDKROOT"
      "--with-macosx-deployment-target=$MACOSX_DEPLOYMENT_TARGET"
    )
  '';
```

This should also obviate the need for `--host`.
