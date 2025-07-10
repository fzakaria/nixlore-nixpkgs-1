From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "nixos/dovecot: improve and harden systemd unit"
Date: Thu, 10 Jul 2025 18:39:05 +0000
Message-ID: <422829.rc2198431263@nixpkgs.nixlore.dev>
In-Reply-To: <422829.patch.fa949a7b1883@nixpkgs.nixlore.dev>
References: <422829@nixpkgs.nixlore.dev> <422829.patch.fa949a7b1883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422829#discussion_r2198431263
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -773,6 +833,12 @@ in
>          assertion = cfg.sieve.scripts != { } -> (cfg.mailUser != null && cfg.mailGroup != null);
>          message = "dovecot requires mailUser and mailGroup to be set when `sieve.scripts` is set";
>        }
> +      {
> +        assertion = config.systemd.services ? dovecot2 == false;
> +        message = ''
> +          Your configuration sets options on the `dovecot2` systemd service. These have no effect until they're migrated to the `dovecot` service.

This was a bit confusing to me (probably because this was set via generated attrs in a module and not explicitly), perhaps reword to

```suggestion
          Your configuration sets options on  `systemd.services.dovecot2`, which has been renamed to `systemd.services.dovecot`.
      
          Please migrate your service settings to `systemd.services.dovecot`.
```
