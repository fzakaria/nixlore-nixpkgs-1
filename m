From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: allow setting security.acme.defaults.server = null to keep old accounts directory
Date: Tue, 04 Jun 2024 19:19:06 +0000
Message-ID: <317257.rc1626499164@nixpkgs.nixlore.dev>
In-Reply-To: <317257.rc1626474962@nixpkgs.nixlore.dev>
References: <317257@nixpkgs.nixlore.dev> <317257.rc1626474962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317257#discussion_r1626499164
X-GitHub-Login: osnyx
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

When we're talking about catching future changes, we should probably also add a test case for `null` to https://github.com/NixOS/nixpkgs/pull/286999 to catch if someone decides to drop this special case *again*.
