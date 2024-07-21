From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: add realmFiles option
Date: Sun, 21 Jul 2024 11:54:23 +0000
Message-ID: <273833.rc1685721147@nixpkgs.nixlore.dev>
In-Reply-To: <273833.rc1685532771@nixpkgs.nixlore.dev>
References: <273833@nixpkgs.nixlore.dev> <273833.rc1685532771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273833#discussion_r1685721147
X-GitHub-Login: rorosen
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

You`re absolutely right. I'm not even sure why this was an attrSet in the first place. Changed it to accept a list of paths now.
