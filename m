From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] convert elisp packages to melpaBuild
Date: Mon, 08 Jan 2024 15:48:15 +0000
Message-ID: <279195.rc1444873084@nixpkgs.nixlore.dev>
In-Reply-To: <279195.rc1444092700@nixpkgs.nixlore.dev>
References: <279195@nixpkgs.nixlore.dev> <279195.rc1444092700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279195#discussion_r1444873084
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix
> @@ -1,24 +1,43 @@
> [...]
> +  outputs = [ "out" "doc" ];
> +
> +  packageRequires = [
>      emacs
>    ];
>  
> +  recipe = writeText "recipe" ''
> +    (sunrise

I have a better idea: a `mkMelpaRecipe` function!
