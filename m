From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: init ansi module
Date: Tue, 14 Nov 2023 03:23:12 +0000
Message-ID: <267189.rc1391940963@nixpkgs.nixlore.dev>
In-Reply-To: <267189.patch.d7304f5d866e@nixpkgs.nixlore.dev>
References: <267189@nixpkgs.nixlore.dev> <267189.patch.d7304f5d866e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267189#discussion_r1391940963
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/ansi.nix b/lib/ansi.nix
> @@ -0,0 +1,42 @@
> [...]
> +    magenta = 5;
> +    cyan = 6;
> +    white = 7;
> +  };
> +  color = {
> +    fg = builtins.mapAttrs (name: value: "${esc}[3${toString value}m") colorCode;
> +    bg = builtins.mapAttrs (name: value: "${esc}[4${toString value}m") colorCode;
> +  };

I think setting the background color is useless enough that we might not even want to have it, even just for completeness.
