From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Wed, 23 Jul 2025 13:09:30 +0000
Message-ID: <416148.rc2225557486@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2223929986@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2223929986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2225557486
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,593 @@
> [...]
> +            !builtins.elem attrName [
> +              "gerbilEnvironmentFile"
> +              "dnsProvider"
> +              "traefikEnvironmentFile"
> +            ]
> +          ) (builtins.attrNames cfg)
> +        )
> +      ++ [

Oops, spoke too soon. If we do this and the user forgets to set these options, they will get a typeError. This can be confusing, so I prefer to give them the more curated error message provided in the assertions.
