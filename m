From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gancio service fixes
Date: Tue, 10 Sep 2024 09:15:46 +0000
Message-ID: <340782.rc1751584500@nixpkgs.nixlore.dev>
In-Reply-To: <340782.patch.3a33b6c3a846@nixpkgs.nixlore.dev>
References: <340782@nixpkgs.nixlore.dev> <340782.patch.3a33b6c3a846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340782#discussion_r1751584500
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
> @@ -54,24 +54,20 @@ in
> [...]
> -            default = "";
> -            example = "/gancio";
> +            default = "http${
> +              lib.optionalString config.services.nginx.virtualHosts."${cfg.settings.hostname}".enableACME "s"
> +            }://${cfg.settings.hostname}";
> +            defaultText = lib.literalExpression ''"https://''${cfg.settings.hostname}"'';
> +            example = "https://demo.gancio.org/gancio";
>              description = "The URL path under which the server is reachable.";

Could you update the description as well? This is an entire URL, not a URL path.
