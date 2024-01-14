From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dovecot: add support for sieve extensions, in particular imapsieve and pipe
Date: Sun, 14 Jan 2024 20:40:08 +0000
Message-ID: <275031.rc1451799641@nixpkgs.nixlore.dev>
In-Reply-To: <275031.patch.7004ee65c2d2@nixpkgs.nixlore.dev>
References: <275031@nixpkgs.nixlore.dev> <275031.patch.7004ee65c2d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275031#discussion_r1451799641
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -113,6 +116,36 @@ let
> [...]
> +    ''
> +    (optionalString (cfg.imapsieve.mailbox != []) ''
> +      ${
> +        concatStringsSep "\n" (flatten (imap1 (
> +            idx: el:
> +              singleton "imapsieve_mailbox${toString idx}_name = ${el.name}"
> +              ++ optional (el.from != null) "imapsieve_mailbox${toString idx}_from = ${el.from}"
> +              ++ optional (el.causes != null) "imapsieve_mailbox${toString idx}_causes = ${el.causes}"

This should have been a list, I believe.
