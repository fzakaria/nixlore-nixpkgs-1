From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stirling-pdf: init module
Date: Sun, 21 Apr 2024 13:07:12 +0000
Message-ID: <305307.rc1573747179@nixpkgs.nixlore.dev>
In-Reply-To: <305307.patch.c372b264eadd@nixpkgs.nixlore.dev>
References: <305307@nixpkgs.nixlore.dev> <305307.patch.c372b264eadd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305307#discussion_r1573747179
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
> @@ -0,0 +1,168 @@
> [...]
> +      default = 8080;
> +      description = ''
> +        Port that Stirling-PDF will listen on.
> +      '';
> +    };
> +
> +    environment = mkOption {
> +      type = attrsOf str;

this type seems too restrictive; since the `environment` option is used only to set `systemd.service.stirling-pdf.environment`, [which also allows `null` and paths](https://search.nixos.org/options?channel=23.11&show=systemd.services.%3Cname%3E.environment&from=0&size=50&sort=relevance&type=packages&query=systemd.services.%3Cname%3E.environment).
