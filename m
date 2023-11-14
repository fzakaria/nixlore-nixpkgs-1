From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: init ansi module
Date: Tue, 14 Nov 2023 03:27:15 +0000
Message-ID: <267189.rc1391942758@nixpkgs.nixlore.dev>
In-Reply-To: <267189.patch.d7304f5d866e@nixpkgs.nixlore.dev>
References: <267189@nixpkgs.nixlore.dev> <267189.patch.d7304f5d866e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267189#discussion_r1391942758
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/ansi.nix b/lib/ansi.nix
> @@ -0,0 +1,42 @@
> [...]
> +    fg = builtins.mapAttrs (name: value: "${esc}[3${toString value}m") colorCode;
> +    bg = builtins.mapAttrs (name: value: "${esc}[4${toString value}m") colorCode;
> +  };
> +  stylize =
> +    # List of ANSI style attributes.
> +    styles:
> +    # Text to encapsulate by style.
> +    text:

This function would be better in a separate PR to keep the scope smaller.
