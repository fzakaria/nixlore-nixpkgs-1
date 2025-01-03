From: "thohlt" <thohlt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Fri, 03 Jan 2025 17:16:34 +0000
Message-ID: <365218.rc1901996974@nixpkgs.nixlore.dev>
In-Reply-To: <365218.rc1901459197@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev> <365218.rc1901459197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#discussion_r1901996974
X-GitHub-Login: thohlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/archtika.nix b/nixos/modules/services/web-apps/archtika.nix
> @@ -0,0 +1,309 @@
> [...]
> +        limit_req_status 429;
> +        limit_req zone=requestLimit burst=20 nodelay;
> +
> +        add_header Strict-Transport-Security "max-age=31536000; includeSubDomains" always;
> +        add_header X-Frame-Options "SAMEORIGIN" always;
> +        add_header X-Content-Type-Options "nosniff" always;
> +        add_header Referrer-Policy "strict-origin-when-cross-origin" always;
> +        add_header Permissions-Policy "accelerometer=(),autoplay=(),camera=(),cross-origin-isolated=(),display-capture=(),encrypted-media=(),fullscreen=(self),geolocation=(),gyroscope=(),keyboard-map=(),magnetometer=(),microphone=(),midi=(),payment=(),picture-in-picture=(self),publickey-credentials-get=(),screen-wake-lock=(),sync-xhr=(self),usb=(),xr-spatial-tracking=(),clipboard-read=(self),clipboard-write=(self),gamepad=(),hid=(),idle-detection=(),interest-cohort=(),serial=(),unload=()" always;

They all have pretty good browser support:
- https://caniuse.com/stricttransportsecurity
- https://caniuse.com/mdn-http_headers_x-frame-options_sameorigin
- https://caniuse.com/mdn-http_headers_x-content-type-options
- https://caniuse.com/mdn-http_headers_referrer-policy_strict-origin-when-cross-origin

As for the permission policies, unsupported policies will simply be ignored and the browser will continue to work without applying that particular restriction. The application also mainly targets the more modern and up-to-date browsers, there are some experimental policies applied.

https://www.permissionspolicy.com/
