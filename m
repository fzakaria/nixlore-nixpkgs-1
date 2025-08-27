From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Wed, 27 Aug 2025 19:29:23 +0000
Message-ID: <388463.rc2305115961@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2305115961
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

Perhaps this is a configuration mistake I made, but for me the surrounding `plugin` section as for 2.3 still seems to be required. Otherwise I'm getting the following error during startup:
```
sieve_extensions: Unknown setting: sieve_extensions
```
The relevant parts of the generated `dovecot.conf` look like this:
```
<SNIP>
service auth {
  user = root
}
  sieve_extensions = 
  sieve_global_extensions = 
  sieve_pipe_bin_dir = /nix/store/m0xadv585sy5z06948fzl58m632v8jcs-sieve-pipe-bins
  sieve_plugins = 
<SNIP>
```
