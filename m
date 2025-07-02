From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/varnish: turn listen addresses into structured config
Date: Wed, 02 Jul 2025 08:01:46 +0000
Message-ID: <421481.rc2179396052@nixpkgs.nixlore.dev>
In-Reply-To: <421481.patch.8046e4a6f8e4@nixpkgs.nixlore.dev>
References: <421481@nixpkgs.nixlore.dev> <421481.patch.8046e4a6f8e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421481#discussion_r2179396052
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/varnish/default.nix b/nixos/modules/services/web-servers/varnish/default.nix
> @@ -118,6 +220,25 @@ in
> [...]
> +
> +    warnings =
> +      if (!isNull cfg.http_address) then
> +        [
> +          "The option `services.varnish.http_address` is deprecated. Use `services.varnish.listen` instead."
> +        ]
> +      else
> +        [ ];

```suggestion
      lib.optional (!isNull cfg.http_address) "The option `services.varnish.http_address` is deprecated. Use `services.varnish.listen` instead.";
```
