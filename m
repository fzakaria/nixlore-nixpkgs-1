From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: allow setting security.acme.defaults.server = null to keep old accounts directory
Date: Tue, 04 Jun 2024 19:01:12 +0000
Message-ID: <317257.rc1626481131@nixpkgs.nixlore.dev>
In-Reply-To: <317257.rc1626474962@nixpkgs.nixlore.dev>
References: <317257@nixpkgs.nixlore.dev> <317257.rc1626474962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317257#discussion_r1626481131
X-GitHub-Login: m1cr0man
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

By the same logic, I doubt that lego would ever make such a change due to the implications for their end users. I also think that users who now set the value to null understand that they adopt the default from Lego and won't need a warning to remind them.
