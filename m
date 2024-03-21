From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/repart-image: refactor to use mkDerivation instead of runCommand
Date: Thu, 21 Mar 2024 10:31:03 +0000
Message-ID: <297224.rc1533612502@nixpkgs.nixlore.dev>
In-Reply-To: <297224.rc1533599273@nixpkgs.nixlore.dev>
References: <297224@nixpkgs.nixlore.dev> <297224.rc1533599273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297224#discussion_r1533612502
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-image.nix b/nixos/modules/image/repart-image.nix
> @@ -78,53 +76,87 @@ let
> [...]
> -  cd $out
> +  dontUnpack = true;
> +  dontConfigure = true;
> +  doCheck = false;
> +
> +  patchPhase = ''
> +    runHook prePatch
> +

This also doesn't make sense. There is no `src`, `unpackPhase`, nothing to do for the default patch phase.
