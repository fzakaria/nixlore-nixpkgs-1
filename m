From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Tue, 01 Jul 2025 15:13:34 +0000
Message-ID: <410912.rc2177869950@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2177859047@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2177859047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2177869950
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -272,22 +211,195 @@ let
> [...]
> +          );
> +
> +          primitiveType = oneOf [
> +            int
> +            str
> +            bool
> +            section
> +          ];

> you can’t put bare paths in cfg.settings or it will try to import (and interpret them as a NixOS module, from what I can see in the stack trace) for some reason.

That's supposed to be handled here: https://github.com/NixOS/nixpkgs/blob/10d45c50054a1c07acaf901482f0b1db6a817a72/nixos/modules/services/mail/dovecot.nix#L122-L125

I suspect what's happening is that `path` values are matching `types.submodule`'s check, since paths are valid module values.

This means they are getting merged as `_section` modules instead of as in-store path string values.

Adding `path` earlier in the `oneOf` union should fix that, although it may mean users can't assign section modules using path values, which could be just as surprising depending on the context.
