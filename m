From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add a checkPhase in the wrapper
Date: Sat, 02 Nov 2024 07:46:15 +0000
Message-ID: <352727.rc1826520197@nixpkgs.nixlore.dev>
In-Reply-To: <352727.patch.564a2846bbd0@nixpkgs.nixlore.dev>
References: <352727@nixpkgs.nixlore.dev> <352727.patch.564a2846bbd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352727#discussion_r1826520197
X-GitHub-Login: GaetanLepage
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

Is this supposed to stay ? I see how it can be an example.
