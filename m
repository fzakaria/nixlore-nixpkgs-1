From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Sun, 12 May 2024 01:21:08 +0000
Message-ID: <305538.rc1597531610@nixpkgs.nixlore.dev>
In-Reply-To: <305538.patch.8d90446d39db@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.patch.8d90446d39db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1597531610
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/cyrus-imap.nix b/nixos/modules/services/mail/cyrus-imap.nix
> @@ -0,0 +1,607 @@
> [...]
> +          example = "tcp";
> +        };
> +        prefork = mkOption {
> +          type = nullOr int;
> +          default = null;
> +          description = ''
> +            The number of instances of this service to always have running and waiting for a connection (for faster initial response time).
> +            This integer value is optional. Note that if you are listening on multiple network types (i.e. ipv4 and ipv6) then one process will be forked for each address, causing twice as many processes as you might expect.

```suggestion
            Amount of instances to always have running and waiting for a connection. This can be used to achieve, for example, faster initial response time.
            If you are listening on multiple network types (i.e. IPv4/IPv6) then a process will be forked for each address, creating twice as many processes as you might expect.
```
