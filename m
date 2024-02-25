From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: Add proper escaping and support for more value types to plugin settings
Date: Sun, 25 Feb 2024 14:24:58 +0000
Message-ID: <286184.rc1501832310@nixpkgs.nixlore.dev>
In-Reply-To: <286184.rc1501090172@nixpkgs.nixlore.dev>
References: <286184@nixpkgs.nixlore.dev> <286184.rc1501090172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286184#discussion_r1501832310
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -1,19 +1,90 @@
> [...]
> +   *
> +   * Reference: https://doc.dovecot.org/settings/types/
> +   */
> +  mkDovecotValue =
> +    value: (
> +      if isString value || isPath value || isDerivation value
> +      then
> +        escapeDovecotString (toString value)

No, this is about [the settings that I mentioned](https://github.com/NixOS/nixpkgs/blob/522d660f2512166ee7320875d9dde072940257b0/nixos/modules/services/mail/dovecot.nix#L551-L553) setting your second variant instead of the first. Even if it works (tbh I didn't assume it would) I think it would be good to change it.
