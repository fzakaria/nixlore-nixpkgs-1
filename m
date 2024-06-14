From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: take into account plugin dependencies
Date: Fri, 14 Jun 2024 20:29:52 +0000
Message-ID: <319325.rc1640327161@nixpkgs.nixlore.dev>
In-Reply-To: <319325.rc1639202336@nixpkgs.nixlore.dev>
References: <319325@nixpkgs.nixlore.dev> <319325.rc1639202336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319325#discussion_r1640327161
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -160,7 +167,17 @@ let
>        + ''
>          rm $out/bin/nvim
>          touch $out/rplugin.vim
> -        makeWrapper ${lib.escapeShellArgs finalMakeWrapperArgs} ${wrapperArgsStr}
> +

Ah. I suppose then just the which check for the function is relevant but the path check is not
