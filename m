From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: use envsubst instead of sed for reading environment variables
Date: Mon, 23 Jun 2025 12:24:46 +0000
Message-ID: <419149.rc2161498217@nixpkgs.nixlore.dev>
In-Reply-To: <419149.rc2161487005@nixpkgs.nixlore.dev>
References: <419149@nixpkgs.nixlore.dev> <419149.rc2161487005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419149#discussion_r2161498217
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
> +            server.secret_key = "$\{SECRET_KEY}";

Actually, it needs both: `\''${3}`. The first is to escape the multiline string in `literalExample`, the second when the example is pasted into an atual NixOS configuration file.

By the way, this shows why using such a common syntax is a bad idea.
