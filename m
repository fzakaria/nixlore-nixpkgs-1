From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/weblate: improve smtp setup; make local postgresql optional; fix
Date: Sun, 26 Jan 2025 12:47:20 +0000
Message-ID: <367522.rc1929764957@nixpkgs.nixlore.dev>
In-Reply-To: <367522.patch.5c10bbf1b28f@nixpkgs.nixlore.dev>
References: <367522@nixpkgs.nixlore.dev> <367522.patch.5c10bbf1b28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367522#discussion_r1929764957
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
> @@ -93,21 +83,32 @@ let
> [...]
>        OTP_WEBAUTHN_RP_ID = SITE_DOMAIN.split(":")[0]
>        OTP_WEBAUTHN_ALLOWED_ORIGINS = [SITE_URL]
> -
>      ''
> -    + lib.optionalString cfg.smtp.enable ''
> -      ADMINS = (("Weblate Admin", "${cfg.smtp.user}"),)
> -
> +    + (lib.optionalString cfg.configurePostgresql ''

The brackets here are not required
