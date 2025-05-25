From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Sun, 25 May 2025 20:32:11 +0000
Message-ID: <388463.rc2106300249@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2106300249
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -288,6 +395,26 @@ in
> [...]
> +        if versionAtLeast (majorMinor cfg.package.version) "2.4" then cfg.package.version else null;
> +      type = with lib.types; nullOr str;
> +      description = "Dovecot configuration version, uses the same versioning as Dovecot.";
> +    };
> +
> +    storageVersion = mkOption {
> +      default =
> +        if versionAtLeast (majorMinor cfg.package.version) "2.4" then cfg.package.version else null;

Same
