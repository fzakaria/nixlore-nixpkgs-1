From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 01 Apr 2025 23:06:21 +0000
Message-ID: <388463.rc2023785562@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2023785562
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -631,30 +587,118 @@ in
> [...]
> -        globally.enable = [ "quota" ];
> -        perProtocol.imap.enable = [ "imap_quota" ];
> -      };
> +          protocols = mkDefault (
> +            lib.strings.concatStringsSep " " (
> +              optional cfg.enableImap "imap" ++ optional cfg.enablePop3 "pop3" ++ optional cfg.enableLmtp "lmtp"
> +            )
> +          );

We should allow

```
protocols = ["imap" "submission" "lmtp"];
```

here so that it can be added to in a sane way. Currently I think that will expand to

```
protocols = imap
protocols = submission
protocols = lmtp
```

which might not work. Adjust it if needed so that lists of normal values get formatted in a single line, I don't think anything should need this type of formatting.
