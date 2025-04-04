From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Fri, 04 Apr 2025 11:45:08 +0000
Message-ID: <388463.rc2028658819@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2023791207@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2023791207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2028658819
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -672,11 +716,15 @@ in
> [...]
> +        ${if (cfg.mailUser != null) then cfg.mailUser else cfg.settings.mail_uid} =
> +          {
> +            description = "Virtual Mail User";
> +            isSystemUser = true;
> +          }
> +          // optionalAttrs (cfg.mailGroup != null || cfg.settings.mail_gid != null) {
> +            group = if (cfg.mailGroup != null) then cfg.mailGroup else cfg.settings.gid;
> +          };

No please, now it's even more duplicated code for something that really doesn't have to be, and now createMailUser is used inconsistently.

I like to not have the module read from settings other than to generate the config file text (i.e. with createMailUser, also have mailUser and mailGroup next to it). It seems preferrable to me to have related options in the same subtree or whatever you want to call it.

The RFC 42 example does the opposite, reading directly from settings though (but it doesn't have a createUser option): https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-1-1

So, reading just from cfg.settings works fine for me too (and either remove mailUser/mailGroup, or just have them set the values in cfg.settings and deprecate them).

But don't read from both of them inline like that! There should be a single source of truth for the user and group in the module, whichever it is.
