From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Tue, 01 Jul 2025 14:33:17 +0000
Message-ID: <410912.rc2177771357@nixpkgs.nixlore.dev>
In-Reply-To: <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2177771357
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -69,34 +85,10 @@ let
> [...]
> -  # or `# $term = some value` because those are comments.
> -  configContainsSetting = lines: term: (match "[[:blank:]]*${term}[[:blank:]]*=.*" lines) != null;
> -
> -  warnAboutExtraConfigCollisions = map mkExtraConfigCollisionWarning (
> -    filter (configContainsSetting cfg.extraConfig) automaticallySetPluginSettings
> +  sievePlugins = concatStringsSep " " (
> +    cfg.sieve.plugins
> +    ++ optional (cfg.imapsieve.mailbox != [ ]) "sieve_imapsieve"

No longer needed in 2.4. I would just forbid cfg.imapsieve in 2.4 because of significant changes to how it’s configured.
