From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nginx: add strictTransportSecurity options
Date: Tue, 22 Oct 2024 14:36:20 +0000
Message-ID: <350302.rc1810857126@nixpkgs.nixlore.dev>
In-Reply-To: <350302.rc1810743208@nixpkgs.nixlore.dev>
References: <350302@nixpkgs.nixlore.dev> <350302.rc1810743208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350302#discussion_r1810857126
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -212,6 +212,86 @@ with lib;
> [...]
> +    strictTransportSecurity = {
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Whether to enable HTTP Strict Transport Security (HSTS). This sends
> +          the header "strict-transport-security: max-age=63072000" on all
> +          responses, which tells clients to refuse to use an insecure HTTP

I made this change, but FWIW I think the benefits from eliminating duplication are somewhat outweighed by the decreased readability of the doc. I think it's nice for the `enable` doc to give a more comprehensive overview of what people are signing up for when they enable HSTS. The default for `seconds` is a surprisingly long time, so I think it's good to highlight it and give the conversion to years, which I can't do without making the compromise of a little duplication.
