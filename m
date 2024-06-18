From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Tue, 18 Jun 2024 00:39:44 +0000
Message-ID: <299309.rc1643584140@nixpkgs.nixlore.dev>
In-Reply-To: <299309.patch.4f81a570b282@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev> <299309.patch.4f81a570b282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#discussion_r1643584140
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
> @@ -71,14 +70,6 @@ let
> [...]
>  
> -            oidcIssuerPrivateKeyFile = mkOption {
> -              type = types.nullOr types.path;
> -              default = null;
> -              description = ''
> -                Path to your private key file used to encrypt OIDC JWTs.
> -              '';
> -            };

Probably better to leave in the defunct option, than to remove the dead assertion.

I think we can mark it as `internal`, so that it doesn't show up in the option reference any more.
