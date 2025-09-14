From: "shokerplz" <shokerplz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cloudflare-ddns: init at 1.15.1
Date: Sun, 14 Sep 2025 23:10:36 +0000
Message-ID: <394668.rc2347632756@nixpkgs.nixlore.dev>
In-Reply-To: <394668.rc2342562732@nixpkgs.nixlore.dev>
References: <394668@nixpkgs.nixlore.dev> <394668.rc2342562732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394668#discussion_r2347632756
X-GitHub-Login: shokerplz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflare-ddns.nix b/nixos/modules/services/networking/cloudflare-ddns.nix
> @@ -0,0 +1,327 @@
> [...]
> +      description = "Cloudflare DDNS service user";
> +      isSystemUser = true;
> +      group = cfg.group;
> +      home = "/var/lib/${cfg.user}";
> +    };
> +    users.groups.${cfg.group} = { };
> +
> +    systemd.tmpfiles.rules = [

If I got you right and you're referring to systemd.tmpfiles.settings, then done
