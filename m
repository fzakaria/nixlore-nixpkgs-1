From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: Add proper escaping and support for more value types to plugin settings
Date: Fri, 23 Feb 2024 19:31:37 +0000
Message-ID: <286184.rc1501090172@nixpkgs.nixlore.dev>
In-Reply-To: <286184.patch.18703407f206@nixpkgs.nixlore.dev>
References: <286184@nixpkgs.nixlore.dev> <286184.patch.18703407f206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286184#discussion_r1501090172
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

With this, you'll have to pass the list as-is to pluginSettings for sieve.plugins, sieve.extensions and sieve.globalExtensions, otherwise it will quote the values:

```
plugin {
  [...]
  sieve_extensions = "+notify +imapflags +vnd.dovecot.filter"
  sieve_global_extensions = "+vnd.dovecot.environment +vnd.dovecot.pipe"
  sieve_pipe_bin_dir = /nix/store/9g0l06qac224hd2m0ixj0mhf25mh0662-sieve-pipe-bins
  sieve_plugins = "sieve_imapsieve sieve_extprograms"
} 
```
