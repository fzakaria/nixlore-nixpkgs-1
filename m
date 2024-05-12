From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Sun, 12 May 2024 02:34:15 +0000
Message-ID: <305538.rc1597538129@nixpkgs.nixlore.dev>
In-Reply-To: <305538.rc1597533445@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.rc1597533445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1597538129
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/cyrus-imap.nix b/nixos/modules/services/mail/cyrus-imap.nix
> @@ -0,0 +1,607 @@
> [...]
> +          '';
> +          example = 0;
> +        };
> +        at = mkOption {
> +          type = nullOr int;
> +          default = null;
> +          description = ''
> +            The time (24-hour format) at which to run the command each day. If set to a valid time (0000-2359), period is automatically set to 1440. This string argument is optional.

Ah cyrus.conf provides four types of process. Each has different options, but the syntax is the same. To reuse them in the generator, I defined them in one set.
