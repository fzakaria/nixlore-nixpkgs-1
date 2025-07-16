From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: use envsubst instead of sed for reading environment variables
Date: Wed, 16 Jul 2025 08:56:12 +0000
Message-ID: <419149.rc2209722468@nixpkgs.nixlore.dev>
In-Reply-To: <419149.rc2186054725@nixpkgs.nixlore.dev>
References: <419149@nixpkgs.nixlore.dev> <419149.rc2186054725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419149#discussion_r2209722468
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -90,12 +89,12 @@ in
>          example = literalExpression ''
>            { server.port = 8080;
>              server.bind_address = "0.0.0.0";
> -            server.secret_key = "@SEARX_SECRET_KEY@";
> +            server.secret_key = "''${SECRET_KEY}";

> How does envsubs support $variable?

I'm not sure what you're asking. It seems to support both `${variable}` and `$variable` syntaxes, see https://github.com/a8m/envsubst?tab=readme-ov-file#docs.
