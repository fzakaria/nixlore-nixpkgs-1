From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: Add proper escaping and support for more value types to plugin settings
Date: Sun, 10 Mar 2024 15:54:49 +0000
Message-ID: <286184.rc1518885970@nixpkgs.nixlore.dev>
In-Reply-To: <286184.rc1515349666@nixpkgs.nixlore.dev>
References: <286184@nixpkgs.nixlore.dev> <286184.rc1515349666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286184#discussion_r1518885970
X-GitHub-Login: ntninja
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

This is a cool trick! :+1:
