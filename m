From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nginx: add strictTransportSecurity options
Date: Tue, 22 Oct 2024 13:44:10 +0000
Message-ID: <350302.rc1810759492@nixpkgs.nixlore.dev>
In-Reply-To: <350302.rc1810745801@nixpkgs.nixlore.dev>
References: <350302@nixpkgs.nixlore.dev> <350302.rc1810745801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350302#discussion_r1810759492
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -212,6 +212,86 @@ with lib;
> [...]
> +          HSTS is recommended in cases where you can reliably serve HTTPS, but
> +          very annoying if you temporarily set it up but then want to use HTTP
> +          again, so it is not enabled by default.
> +        '';
> +      };
> +
> +      seconds = mkOption {
> +        type = types.int;

I think 0 is also an allowed value here, and makes some sense to ask clients to clear HSTS settings, so `types.ints.unsigned`?
