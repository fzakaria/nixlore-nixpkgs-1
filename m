From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add option addMimeTypes
Date: Thu, 12 Sep 2024 18:12:37 +0000
Message-ID: <341414.rc1757351960@nixpkgs.nixlore.dev>
In-Reply-To: <341414.patch.014acd08523e@nixpkgs.nixlore.dev>
References: <341414@nixpkgs.nixlore.dev> <341414.patch.014acd08523e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341414#discussion_r1757351960
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -128,18 +128,22 @@ let
> [...]
> +  mimeTypesConfig = toString (flip mapAttrsToList cfg.mimeTypes (mimeTypes: extension: ''
> +    ${mimeTypes} ${concatStringsSep " " extension};
> +  ''));
> +
>    commonHttpConfig = ''
>        # Load mime types.
> -      include ${cfg.defaultMimeTypes};
> +      default_type application/octet-stream;

Despite the docs claiming otherwise I've experienced nginx settings to sometimes be order dependent. Does it make sense to move `default_type` here?
