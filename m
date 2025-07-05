From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: use envsubst instead of sed for reading environment variables
Date: Sat, 05 Jul 2025 10:18:22 +0000
Message-ID: <419149.rc2187057690@nixpkgs.nixlore.dev>
In-Reply-To: <419149.rc2186054725@nixpkgs.nixlore.dev>
References: <419149@nixpkgs.nixlore.dev> <419149.rc2186054725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419149#discussion_r2187057690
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

envsubs seems to support `$variable` as well. I would use that to avoid the escaping mess with Nix antiquotation.
