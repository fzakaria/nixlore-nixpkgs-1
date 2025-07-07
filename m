From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: remove dependencies on build time only dependencies
Date: Mon, 07 Jul 2025 21:34:56 +0000
Message-ID: <423266.rc2191044957@nixpkgs.nixlore.dev>
In-Reply-To: <423266.patch.50343562c84a@nixpkgs.nixlore.dev>
References: <423266@nixpkgs.nixlore.dev> <423266.patch.50343562c84a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423266#discussion_r2191044957
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
> @@ -333,19 +334,31 @@ let
> [...]
>              ]
>              ++ lib.optionals (lib.versionAtLeast version "8.4") [
>                ./fix-paths-php84.patch
>              ]
>              ++ extraPatches;
>  
> +          postPatch = ''
> +            substituteInPlace scripts/phpize.in \

Why not use `replaceVars` on the patch?
