From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Wed, 26 Mar 2025 13:46:00 +0000
Message-ID: <388463.rc2014184405@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2014184405
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -106,6 +119,63 @@ let
> [...]
> +
> +  toDoveConf =
> +    conf:
> +    concatStringsSep "\n" (
> +      [
> +        ''
> +          dovecot_config_version = 2.4
> +          dovecot_storage_version = 2.4

People should be able to set this. Read it from cfg.settings, and set a default in config if the version is >= 2.4. (Like the dovecot package version, the default for this should probably also be bound to stateVersion in the future?)
