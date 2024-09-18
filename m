From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/headscale: add nginx config
Date: Wed, 18 Sep 2024 09:18:27 +0000
Message-ID: <313017.rc1764696891@nixpkgs.nixlore.dev>
In-Reply-To: <313017.patch.8f689b1330b3@nixpkgs.nixlore.dev>
References: <313017@nixpkgs.nixlore.dev> <313017.patch.8f689b1330b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313017#discussion_r1764696891
X-GitHub-Login: kradalby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -462,6 +462,22 @@ in {
>        isSystemUser = true;
>      };
>  
> +    services.nginx = {

I want to call out that as a project, headscale is not recommending to put proxies in front as odd behaviour might occur.

That said, I am running it with a proxy, and it is more of a "if you dont get it right, you might run into strange and weird behaviour", so I am more positive to giving everyone the same tried and tested config than having people concoct up their own stuff.

I would also say that if we add nginx options in the module, it should cover other "easy to mess up" scenarios like gRPC and potentially metrics, here is how I do it for my config:
https://github.com/kradalby/dotfiles/blob/master/machines/headscale.oracldn/headscale.nix#L164-L169
