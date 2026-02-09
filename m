From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Mon, 09 Feb 2026 07:11:20 +0000
Message-ID: <388463.rc2780979087@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2780979087
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -287,6 +397,25 @@ in
> [...]
> +      defaultText = lib.literalMD "Dovecot [{option}`package`](#opt-services.dovecot2.package)'s version or `null` when older than 2.4";
> +      type = with lib.types; nullOr str;
> +      description = "Dovecot configuration version, uses the same versioning as Dovecot.";
> +    };
> +
> +    settings.storageVersion = mkOption {
> +      default = if versionAtLeast cfg.package.version "2.4" then cfg.package.version else null;
> +      defaultText = lib.literalMD "Dovecot [{option}`package`](#opt-services.dovecot2.package)'s version or `null` when older than 2.4";

Seems that `literalExpression` will be more straightforward here.
