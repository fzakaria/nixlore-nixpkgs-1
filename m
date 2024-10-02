From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: make the derivation more composable
Date: Wed, 02 Oct 2024 22:21:23 +0000
Message-ID: <344541.rc1785307168@nixpkgs.nixlore.dev>
In-Reply-To: <344541.rc1780185602@nixpkgs.nixlore.dev>
References: <344541@nixpkgs.nixlore.dev> <344541.rc1780185602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344541#discussion_r1785307168
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -13,113 +13,45 @@
> [...]
>          defaultPlugin = {
>            plugin = null;
>            config = null;
>            optional = false;
>          };
>        in
> +        # TODO use (coercedTo package (v: { plugin = v; }) pluginWithConfigType);
>          map (x: defaultPlugin // (if (x ? plugin) then x else { plugin = x; })) plugins;

I have some local code that uses nixosModule to generate the neovim config. Sadly I cant ever seem to finish it. It's not releveant here I will remove the comment
