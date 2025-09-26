From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Fri, 26 Sep 2025 20:29:53 +0000
Message-ID: <388463.rc2383432695@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2305115961@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2305115961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2383432695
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

I'm still a little confused by the Sieve option situation, but I found that I had to manually add pigeonhole to environment.systemPackages and had to enable sieve for lmtp. So apparently it doesn't really work without having Sieve enabled?
