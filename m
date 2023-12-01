From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: make redirect status code configurable
Date: Fri, 01 Dec 2023 21:34:49 +0000
Message-ID: <271506.rc1412592896@nixpkgs.nixlore.dev>
In-Reply-To: <271506.patch.a3c60d2ddc9f@nixpkgs.nixlore.dev>
References: <271506@nixpkgs.nixlore.dev> <271506.patch.a3c60d2ddc9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271506#discussion_r1412592896
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -307,8 +308,20 @@ with lib;
> [...]
> +      type = types.ints.between 300 399;
> +      default = 301;
> +      example = "308";
> +      description = lib.mdDoc ''
> +        HTTP status used by `globalRedirect` and `forceSSL`. Possible usecases
> +        include temporary (302, 307) redirects, keeping the request method and
> +        body (307, 308), or explicitly resetting the method to GET (303).
> +        See https://developer.mozilla.org/en-US/docs/Web/HTTP/Redirections.

```suggestion
        See <https://developer.mozilla.org/en-US/docs/Web/HTTP/Redirections>.
```
