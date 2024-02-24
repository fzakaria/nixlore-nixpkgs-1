From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: Add proper escaping and support for more value types to plugin settings
Date: Sat, 24 Feb 2024 17:22:06 +0000
Message-ID: <286184.rc1501644365@nixpkgs.nixlore.dev>
In-Reply-To: <286184.rc1501090172@nixpkgs.nixlore.dev>
References: <286184@nixpkgs.nixlore.dev> <286184.rc1501090172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286184#discussion_r1501644365
X-GitHub-Login: ntninja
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

Is this about having to write

```nix
services.dovecot = {
    pluginSettings = {
        sieve_extensions = ["+notify" "+imapflags" "+vnd.dovecot.filter"];
    };
};
```

vs

```nix
services.dovecot = {
    pluginSettings = {
        sieve_extensions = "+notify +imapflags +vnd.dovecot.filter";
    };
};
```

?

If so, that is intended behaviour since the former denotes a list of strings (which this is), while the latter denotes a since string containing spaces. (Having it declared as a list also means others can later use `mkBefore`/`mkAfter` in their own configs to easily extend it without conflicts or `mkForce`.)

Dovecot isn’t very strict about these type differences in practice, so both of the above actually work. On the hand, a configuration value of `sieve_extensions = "+notify" "+imapflags" "+vnd.dovecot.filter"` *doesn’t* work, even though the documentation says it should. As far as I can tell, all of those “should work but doesn’t” cases boil down to being space-separated words which the regex mentioned in the previous comment gracefully handles by making sure the quoting is only applied when it is actually needed due to the contents containing “special characters” (spaces, quotation marks, backslashes, file redirects, comment signs, empty strings). I actually have an extended version of what I’m proposing here (uses the same code also for global assignments, mailboxes, services and service listeners) in use and as long as one follows the only-quote-when-needed rule, even complex configurations are successfully generated and parsed by Dovecot with this.
