From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tgpt: 2.0.4 -> 2.7.1, set `passthru.updateScript`, move to `by-name`
Date: Fri, 01 Mar 2024 23:06:14 +0000
Message-ID: <286236.rc1509655821@nixpkgs.nixlore.dev>
In-Reply-To: <286236.rc1483341630@nixpkgs.nixlore.dev>
References: <286236@nixpkgs.nixlore.dev> <286236.rc1483341630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286236#discussion_r1509655821
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tg/tgpt/package.nix b/pkgs/by-name/tg/tgpt/package.nix
> @@ -1,26 +1,29 @@
>  { lib
>  , buildGoModule
>  , fetchFromGitHub
> +, nix-update-script

Okay, what exactly is the concern with being explicit regardless? It simply makes it easier to update so that no one has to guess which update script may or may not work with the package. And this is a common pattern in nixpkgs, even [documented in the manual](https://nixos.org/manual/nixpkgs/unstable/#var-passthru-updateScript): 

> A common pattern is to use the [`nix-update-script`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/common-updater/nix-update.nix) attribute provided in Nixpkgs, which runs [`nix-update`](https://github.com/Mic92/nix-update):
> 
> ```nix
> passthru.updateScript = nix-update-script { };
> ```
