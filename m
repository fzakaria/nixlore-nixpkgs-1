From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Wed, 27 Aug 2025 17:42:04 +0000
Message-ID: <388463.rc2304843074@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2304843074
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -105,107 +109,205 @@ let
> [...]
> +          maildir_copy_with_hardlinks = yes
> +          pop3_uidl_format = %{uidvalidity}%{uid}
> +
> +          auth_mechanisms = plain login
> +
> +          service auth {
> +            user = root
> +          }

I wasn't quite sure about the rationale of this setting when I stumbled on it while reviewing, so I looked it up. [The docs](https://doc.dovecot.org/2.4.0/core/config/system_users.html#authentication-process-user) say the following about services:

>The user must have access to your [passdb](https://doc.dovecot.org/2.4.0/core/config/auth/passdb.html) and [userdb](https://doc.dovecot.org/2.4.0/core/config/auth/userdb.html). It's not used for anything else. The default is to use root, because it's guaranteed to have access to all the password databases. If you don't need this, you should change it to $SET:default_internal_user.

So while setting root is a one-size-fits-all solution, it is not always ideal because it is not required in many cases. It is possible to override it using `extraConfig`.

Perhaps the setting would benefit from a short comment explaining the rationale, but this can wait for the rfc42 PR. 
Just leaving this finding for posterity.
