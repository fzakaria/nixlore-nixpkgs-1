From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add a checkPhase in the wrapper
Date: Sat, 02 Nov 2024 17:06:21 +0000
Message-ID: <352727.rc1826603093@nixpkgs.nixlore.dev>
In-Reply-To: <352727.rc1826520197@nixpkgs.nixlore.dev>
References: <352727@nixpkgs.nixlore.dev> <352727.rc1826520197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352727#discussion_r1826603093
X-GitHub-Login: MattSturgeon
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

> I was not sure how to test for a build failure.

You can use [`pkgs.testers.testBuildFailure`](https://nixos.org/manual/nixpkgs/unstable/#tester-testBuildFailure) to make a test that passes when the derivation you pass to it fails.

We use this in nixvim: https://github.com/nix-community/nixvim/blob/main/tests/failing-tests.nix
