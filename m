From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: add realmFiles option
Date: Sat, 20 Jul 2024 20:40:11 +0000
Message-ID: <273833.rc1685532771@nixpkgs.nixlore.dev>
In-Reply-To: <273833.patch.cd10f9a8745b@nixpkgs.nixlore.dev>
References: <273833@nixpkgs.nixlore.dev> <273833.patch.cd10f9a8745b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273833#discussion_r1685532771
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -272,6 +272,21 @@ in
>          '';
>        };
>  
> +      realmFiles = mkOption {
> +        type = attrsOf str;

wouldn't be list of paths more intuitive? was kind of surprised that i have to pass strings to it. using file paths could be also good for secrets so they won't get imported into the store
