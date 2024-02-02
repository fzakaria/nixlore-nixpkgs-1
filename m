From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atlauncher: refactor
Date: Fri, 02 Feb 2024 12:38:50 +0000
Message-ID: <283227.rc1476008053@nixpkgs.nixlore.dev>
In-Reply-To: <283227.patch.d432b38d31b0@nixpkgs.nixlore.dev>
References: <283227@nixpkgs.nixlore.dev> <283227.patch.d432b38d31b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283227#discussion_r1476008053
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -39,22 +38,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      exec = finalAttrs.pname;
> -      icon = finalAttrs.pname;
> -      desktopName = "ATLauncher";
>        categories = [ "Game" ];
> +      desktopName = "ATLauncher";
> +      exec = "atlauncher";
> +      icon = finalAttrs.pname;
> +      name = finalAttrs.pname;

Please don't use this.

`name = finalAttrs.pname;` is nice for DRY but creates a binding that goes too far.
If, for some reason, the `pname` changes, the icon is not supposed to change.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
