From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 06 Apr 2025 20:57:44 +0000
Message-ID: <361571.rc2030269597@nixpkgs.nixlore.dev>
In-Reply-To: <361571.patch.727fe21d5dce@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.patch.727fe21d5dce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2030269597
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pihole-web.nix b/nixos/modules/services/web-apps/pihole-web.nix
> @@ -0,0 +1,144 @@
> [...]
> +        add_header X-Frame-Options "SAMEORIGIN";
> +        add_header X-XSS-Protection "0";
> +        add_header X-Content-Type-Options "nosniff";
> +        add_header Content-Security-Policy "default-src 'self'; script-src 'self' 'unsafe-inline' 'unsafe-eval'; style-src 'self' 'unsafe-inline';";
> +        add_header X-Permitted-Cross-Domain-Policies "none";
> +        add_header Referrer-Policy "same-origin";
> +      '';
> +    };

Not everyone uses nginx; I would remove this or put it under an `enableNginxReverseProxy` option or something. At the very least, I wouldn't enable this by default, as it is a bit surprising to automatically configure it. Afaik, most web services in nixos don't automatically configure reversed proxy stuff.
