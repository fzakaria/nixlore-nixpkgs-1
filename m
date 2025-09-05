From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Fri, 05 Sep 2025 14:07:16 +0000
Message-ID: <388463.rc2325204797@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2305115961@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2305115961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2325204797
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

oh sorry I see what you mean, [upstream documentation abt 2.3 -> 2.4](https://doc.dovecot.org/2.4.0/installation/upgrade/2.3-to-2.4.html#converted-settings) states that all `plugin` options are now global options

it seems like the sieve page also lists `sieve_extensions` as a global setting: https://doc.dovecot.org/2.4.0/core/plugins/sieve.html#script-storage

on this branch using dovecot 2.4, `doveconf -c dovecot.conf` seems to parse my test config just fine:

```
[..]
quota_storage_size = 5G
sendmail_path = /run/wrappers/bin/sendmail
sieve_extensions =
sieve_extensions {
  fileinto = yes
}
sieve_global_extensions =
sieve_global_extensions {
  vnd.dovecot.pipe = yes
  vnd.dovecot.environment = yes
}
sieve_pipe_bin_dir = /nix/store/pqs7ql37xw93bihbcaxp3ai7r1ppcyvj-sieve-pipe-bins
[..]
```

(are you at nixcon by any chance? that would simplify debugging :p)

***

just noticed that I am using the wrong options for sieve bin dir, `sieve_script_bin_dir` got renamed to `sieve_script_bin_path`, and I'm also not using these options correctly in the RFC 42 PR - added to my TODO list
