From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Wed, 29 Jan 2025 17:50:12 +0000
Message-ID: <365218.rc1934335645@nixpkgs.nixlore.dev>
In-Reply-To: <365218.patch.5f7664a53b51@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev> <365218.patch.5f7664a53b51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#discussion_r1934335645
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/archtika.nix b/nixos/modules/services/web-apps/archtika.nix
> @@ -0,0 +1,317 @@
> [...]
> +        recommendedOptimisation = true;
> +
> +        appendHttpConfig = ''
> +          add_header Strict-Transport-Security "max-age=31536000; includeSubDomains" always;
> +          add_header X-Frame-Options "SAMEORIGIN" always;
> +          add_header X-Content-Type-Options "nosniff" always;
> +          add_header Referrer-Policy "strict-origin-when-cross-origin" always;
> +          add_header Permissions-Policy "accelerometer=(),autoplay=(),camera=(),cross-origin-isolated=(),display-capture=(),encrypted-media=(),fullscreen=(self),geolocation=(),gyroscope=(),keyboard-map=(),magnetometer=(),microphone=(),midi=(),payment=(),picture-in-picture=(self),publickey-credentials-get=(),screen-wake-lock=(),sync-xhr=(self),usb=(),xr-spatial-tracking=(),clipboard-read=(self),clipboard-write=(self),gamepad=(),hid=(),idle-detection=(),interest-cohort=(),serial=(),unload=()" always;

Probably some of those will log warnings in some browsers. We probably just want to omit this.
