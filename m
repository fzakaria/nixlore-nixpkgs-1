From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/hysteria: init
Date: Thu, 04 Jul 2024 10:16:29 +0000
Message-ID: <307601.rc1665489058@nixpkgs.nixlore.dev>
In-Reply-To: <307601.rc1665484055@nixpkgs.nixlore.dev>
References: <307601@nixpkgs.nixlore.dev> <307601.rc1665484055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307601#discussion_r1665489058
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hysteria.nix b/nixos/modules/services/networking/hysteria.nix
> @@ -0,0 +1,108 @@
> [...]
> +      ];
> +      default = "server";
> +      description = "Whether to use Hysteria as a client or a server.";
> +    };
> +
> +    configFile = lib.mkOption {
> +      default = null;
> +      type = lib.types.nullOr lib.types.path;

We discussed it in #nixos-zhcn:nichi.co, `utils.genJqSecretsReplacementsSnippet` currently only supports a string as value, and you cannot encrypt a key's name. which is very inconvenient in our use case.

https://matrix.to/#/!cacbMwUwsLZ6GKac:nichi.co/$bbCOBxwEi8pcfbDgIKNNg1HUzoAceqhOLX8ocmViM1w?via=nixos.org&via=nichi.co&via=matrix.org
