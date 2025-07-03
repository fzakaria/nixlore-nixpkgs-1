From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightning-terminal: fixed building frontend and embedding it into backend
Date: Thu, 03 Jul 2025 23:45:37 +0000
Message-ID: <418337.rc2183944424@nixpkgs.nixlore.dev>
In-Reply-To: <418337.patch.0a419572969e@nixpkgs.nixlore.dev>
References: <418337@nixpkgs.nixlore.dev> <418337.patch.0a419572969e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418337#discussion_r2183944424
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
> @@ -1,8 +1,13 @@
>  {
>    lib,
> +  stdenv,
>    buildGoModule,
>    fetchFromGitHub,
> -  mkYarnPackage,

Not necessary AFAICS because upstream's `app/yarn.lock` is still `v1`, but this will help the current [phasing-out of `mkYarnPackage` in favor or the newer `yarn*Hook`](https://github.com/NixOS/nixpkgs/issues/324246). 
This is also what enables to [stop vendoring `package.json`](https://github.com/NixOS/nixpkgs/issues/296856#issuecomment-2003342337).
