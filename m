From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add option addMimeTypes
Date: Thu, 12 Sep 2024 18:14:54 +0000
Message-ID: <341414.rc1757354715@nixpkgs.nixlore.dev>
In-Reply-To: <341414.patch.014acd08523e@nixpkgs.nixlore.dev>
References: <341414@nixpkgs.nixlore.dev> <341414.patch.014acd08523e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341414#discussion_r1757354715
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -642,6 +646,21 @@ in
> [...]
> +        default = {};
> +        example = literalExpression ''
> +          "application/atom+xml" = [ "atom" ];
> +          "image/jpeg" = [ "jpg" "jpef" ];
> +          "text/css" = [ "css" ];
> +        '';
> +        description = ''
> +          Allow configure and use custom mime-types.

```suggestion
          Configure custom mime-types for various file extensions.
          {option}`services.nginx.defaultMimeTypes` will be used if this option is empty.
```
