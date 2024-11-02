From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add a checkPhase in the wrapper
Date: Sat, 02 Nov 2024 16:12:40 +0000
Message-ID: <352727.rc1826595177@nixpkgs.nixlore.dev>
In-Reply-To: <352727.rc1826520197@nixpkgs.nixlore.dev>
References: <352727@nixpkgs.nixlore.dev> <352727.rc1826520197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352727#discussion_r1826595177
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
> @@ -55,9 +55,11 @@ let
> [...]
>      plugins = [ {
>          plugin = vimPlugins.luasnip;
> -
>        }
>      ];
> +    doCheck = true;
> +    # build should fail when this gets uncommented
> +    # luaRcContent = "toto";

I was not sure how to test for a build failure. So I added this to be able to check. Happy to remove it or you have another suggestion
