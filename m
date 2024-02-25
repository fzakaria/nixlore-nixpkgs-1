From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: Add proper escaping and support for more value types to plugin settings
Date: Sun, 25 Feb 2024 14:35:38 +0000
Message-ID: <286184.rc1501834129@nixpkgs.nixlore.dev>
In-Reply-To: <286184.rc1501090172@nixpkgs.nixlore.dev>
References: <286184@nixpkgs.nixlore.dev> <286184.rc1501090172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286184#discussion_r1501834129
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

I guess with this at least sieve.plugins could be removed since it just passes the value through directly.
If you do that though then I'd make pluginSettings a submodule with freeformType like [here](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/config/nix.nix#L173) so the description and example can be kept.
