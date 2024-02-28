From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `pkgs.substitute`: Deprecate `replacements`, introduce `substitutions` that can handle spaces
Date: Wed, 28 Feb 2024 23:29:17 +0000
Message-ID: <287364.rc1506796030@nixpkgs.nixlore.dev>
In-Reply-To: <287364.rc1503426438@nixpkgs.nixlore.dev>
References: <287364@nixpkgs.nixlore.dev> <287364.rc1503426438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287364#discussion_r1506796030
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/substitute/substitute.nix b/pkgs/build-support/substitute/substitute.nix
> @@ -1,14 +1,54 @@
> [...]
> +  inherit name;
>    builder = ./substitute.sh;
>    inherit (args) src;
>    preferLocalBuild = true;
>    allowSubstitutes = false;
> -} // args // { replacements = args.replacements; })
> +} // args // lib.optionalAttrs (args ? substitutions) {
> +  substitutions = lib.escapeShellArgs args.substitutions;

Indeed. The error would be pretty poor if it's not.. I'm adding a better error message :)
