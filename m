From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: Add proper escaping and support for more value types to plugin settings
Date: Thu, 07 Mar 2024 01:05:37 +0000
Message-ID: <286184.rc1515349666@nixpkgs.nixlore.dev>
In-Reply-To: <286184.patch.18703407f206@nixpkgs.nixlore.dev>
References: <286184@nixpkgs.nixlore.dev> <286184.patch.18703407f206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286184#discussion_r1515349666
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -541,18 +636,17 @@ in
> [...]
> +        sieve_global_extensions = (
> +          optional (cfg.sieve.pipeBins != []) "+vnd.dovecot.pipe"
> +        );
> +        sieve_plugins = (
> +          optional (cfg.imapsieve.mailbox != []) "sieve_imapsieve"
> +          ++ optional (cfg.sieve.pipeBins != []) "sieve_extprograms"
> +        );
> +      }));

```suggestion
      pluginSettings = mkMerge [
        sieveScriptSettings
        imapSieveMailboxSettings
        (mkIf (cfg.sieve.pipeBins != []) {
          sieve_plugins = [ "sieve_extprograms" ];
          sieve_global_extensions =  [ "+vnd.dovecot.pipe" ];
        })
        (mkIf (cfg.imapsieve.mailbox != []) {
          sieve_plugins = [ "sieve_imapsieve" ];
        })
      ];
```
This is getting a bit messy. Also that mkDefault shouldn't be needed anymore since both sieveScriptSettings and imapSieveMailboxSettings will be empty until the user sets the corresponding options (and conflicts should error for these).
