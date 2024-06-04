From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: allow setting security.acme.defaults.server = null to keep old accounts directory
Date: Tue, 04 Jun 2024 18:55:12 +0000
Message-ID: <317257.rc1626474962@nixpkgs.nixlore.dev>
In-Reply-To: <317257.patch.d1f07e638201@nixpkgs.nixlore.dev>
References: <317257@nixpkgs.nixlore.dev> <317257.patch.d1f07e638201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317257#discussion_r1626474962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -545,7 +545,7 @@ let
>        };
>  
>        server = mkOption {
> -        type = types.str;
> +        type = types.nullOr types.str;

I think we should add a warning to nudge people to set this explicitly to safeguard us against future changes in lego.
