From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 01 Apr 2025 23:15:11 +0000
Message-ID: <388463.rc2023791653@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2023791653
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -686,8 +734,8 @@ in
>        // optionalAttrs (cfg.group == "dovecot2") {
>          dovecot2.gid = config.ids.gids.dovecot2;
>        }
> -      // optionalAttrs (cfg.createMailUser && cfg.mailGroup != null) {
> -        ${cfg.mailGroup} = { };
> +      // optionalAttrs (cfg.createMailUser && (cfg.mailGroup != null || cfg.settings.mail_gid != null)) {
> +        ${if (cfg.mailGroup != null) then cfg.mailGroup else cfg.settings.mail_gid} = { };

Same thing here, don't read from cfg.settings
