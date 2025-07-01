From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Tue, 01 Jul 2025 14:50:04 +0000
Message-ID: <410912.rc2177819284@nixpkgs.nixlore.dev>
In-Reply-To: <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2177819284
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -625,37 +658,138 @@ in
> [...]
>  
> -      mailPlugins = mkIf cfg.enableQuota {
> -        globally.enable = [ "quota" ];
> -        perProtocol.imap.enable = [ "imap_quota" ];
> -      };
> +        protocols = mkDefault (
> +          optional cfg.enableImap "imap" ++ optional cfg.enablePop3 "pop3" ++ optional cfg.enableLmtp "lmtp"
> +        );

```suggestion
        protocols = optional cfg.enableImap "imap" ++ optional cfg.enablePop3 "pop3" ++ optional cfg.enableLmtp "lmtp";
```

Allow people to add to this without having to use mkDefault themselves.

It might even work as an attrset in 2.4, haven’t tested it. That would be more ideal since it makes it easier to disable protocols which is what these extra options are there for in the first place. i.e. `protocols = { imap = true; … }`
