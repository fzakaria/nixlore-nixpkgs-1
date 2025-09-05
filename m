From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Fri, 05 Sep 2025 12:06:45 +0000
Message-ID: <388463.rc2324917914@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2305115961@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2305115961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2324917914
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -105,107 +109,205 @@ let
> [...]
> +          quota_status_overquota = "552 5.2.2 Mailbox is full"
> +          quota_storage_grace = 10 M
> +        '')
> +
> +        # General plugin settings:
> +        # - sieve is mostly generated here, refer to `pluginSettings` to follow
> +        # the control flow.
> +        (concatMapAttrsStringSep "\n" (key: value: "  ${key} = ${value}") cfg.pluginSettings)

I'm not quite sure what you mean. I know about the huge if else and the plugin being included below for versions, that's precisely what I meant - that the surrounding plugin section is only included for 2.3 and not for 2.4, even though it seems to be required for 2.4 as well. My interpretation of the error message is that Dovecot doesn't understand `sieve_extensions` outside of a plugin section, but I'm not entirely sure about that.
