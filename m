From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nginx: add strictTransportSecurity options
Date: Tue, 22 Oct 2024 13:31:57 +0000
Message-ID: <350302.rc1810737697@nixpkgs.nixlore.dev>
In-Reply-To: <350302.patch.843aa8a01ff9@nixpkgs.nixlore.dev>
References: <350302@nixpkgs.nixlore.dev> <350302.patch.843aa8a01ff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350302#discussion_r1810737697
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -212,6 +212,86 @@ with lib;
> [...]
> +        default = false;
> +        description = ''
> +          Whether to enable HTTP Strict Transport Security (HSTS). This sends
> +          the header "strict-transport-security: max-age=63072000" on all
> +          responses, which tells clients to refuse to use an insecure HTTP
> +          connection for this host for the next 63072000 seconds (approximately
> +          2 years), or for the duration specified by
> +          `strictTransportSecurity.seconds` if set. This helps protects against

This always uses the seconds options and has no internal default.
