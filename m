From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Sun, 28 Sep 2025 09:17:43 +0000
Message-ID: <388463.rc2385166938@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2305115961@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2305115961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2385166938
X-GitHub-Login: Jappie3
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

those changes were introduced back in https://github.com/NixOS/nixpkgs/pull/387642 iirc
