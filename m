From: "TGRCdev" <TGRCdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: add CAPTCHA support
Date: Mon, 10 Feb 2025 18:07:05 +0000
Message-ID: <380847.rc1949644765@nixpkgs.nixlore.dev>
In-Reply-To: <380847.rc1949537368@nixpkgs.nixlore.dev>
References: <380847@nixpkgs.nixlore.dev> <380847.rc1949537368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380847#discussion_r1949644765
X-GitHub-Login: TGRCdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -404,9 +456,38 @@ in
> [...]
> +      prefixTable = {
> +        image = "IMAGE";
> +        recaptcha = "RECAPTCHA";
> +        hcaptcha = "HCAPTCHA";
> +        mcaptcha = "MCAPTCHA";
> +        cfturnstile = "CF_TURNSTILE";
> +      };
> +      captchaPrefix = optionalString cfg.captcha.enable (prefixTable."${cfg.captcha.type}");

`captchaPrefix` is an intermediate value used for setting up the `app.ini` settings, not a setting itself.
