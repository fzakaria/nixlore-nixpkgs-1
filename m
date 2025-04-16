From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Wed, 16 Apr 2025 21:46:16 +0000
Message-ID: <361571.rc2047814193@nixpkgs.nixlore.dev>
In-Reply-To: <361571.rc2030269597@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.rc2030269597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2047814193
X-GitHub-Login: averyvigolo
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

Removed now - pihole-ftl starts its own HTTP server, so setting up a reverse proxy is optional, and will be left as an exercise to the user
