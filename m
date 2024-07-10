From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: Install git if flake support is enabled
Date: Wed, 10 Jul 2024 13:11:24 +0000
Message-ID: <326020.rc1672242606@nixpkgs.nixlore.dev>
In-Reply-To: <326020.rc1671615045@nixpkgs.nixlore.dev>
References: <326020@nixpkgs.nixlore.dev> <326020.rc1671615045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326020#discussion_r1672242606
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
> @@ -386,5 +386,11 @@ in
>          )
>        );
>      };
> +
> +    # Enable git if flake support is enabled
> +    programs.git = mkIf (builtins.match ".*flakes.*" != null) {

`nix.settings.experimental_features` isn't a thing though???

https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=experimental_features

> I don't know how this work. This is a syntax error.

Forgot to put that there, whoops. That concern is resolved.
