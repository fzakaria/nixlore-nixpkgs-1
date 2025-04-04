From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Fri, 04 Apr 2025 18:32:51 +0000
Message-ID: <388463.rc2029270745@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2023791207@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2023791207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2029270745
X-GitHub-Login: Jappie3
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

> No please, now it's even more duplicated code for something that really doesn't have to be, and now createMailUser is used inconsistently.

Apologies, I threw that example together way too quickly 😅

> I like to not have the module read from settings other than to generate the config file text (i.e. with createMailUser, also have mailUser and mailGroup next to it). It seems preferrable to me to have related options in the same subtree or whatever you want to call it.

I'm honestly more a fan of reading from settings, otherwise we're telling users "use services.dovecot2.settings for everything & read the dovecot manual for what values to use - except for these two, we override them in the NixOS module with the values of mailUser & mailGroup."

`mailUser` & `mailGroup` (or `mail_uid` & `mail_gid`) are in the first place values for dovecot to use, and we - nixpkgs maintainers - need to make sure dovecot runs using config provided via the module, and thus we need to create the user & group according to what dovecot needs.

Then again, this is my opinion - you're the maintainer and more experienced than me, if you want to veto this I won't press the issue :)
