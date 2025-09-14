From: "shokerplz" <shokerplz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cloudflare-ddns: init at 1.15.1
Date: Sun, 14 Sep 2025 23:32:12 +0000
Message-ID: <394668.rc2347645222@nixpkgs.nixlore.dev>
In-Reply-To: <394668.rc2342563895@nixpkgs.nixlore.dev>
References: <394668@nixpkgs.nixlore.dev> <394668.rc2342563895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394668#discussion_r2347645222
X-GitHub-Login: shokerplz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflare-ddns.nix b/nixos/modules/services/networking/cloudflare-ddns.nix
> @@ -0,0 +1,327 @@
> [...]
> +    uptimeKuma = lib.mkOption {
> +      type = lib.types.nullOr lib.types.str;
> +      default = null;
> +      description = "URL for Uptime Kuma push monitor endpoint (optional).";
> +      example = "https://status.example.com/api/push/tag?status=up&msg=OK&ping=";
> +    };
> +
> +    shoutrrr = lib.mkOption {

At the moment no, this is experimental feature as per developer of the cloudflare-ddns and urls should be passed as env variable in a form of a new-line separated string, so even with separate env file (like cf api token) it wouldn't work very reliably (for example https://github.com/favonia/cloudflare-ddns/issues/1060 )
