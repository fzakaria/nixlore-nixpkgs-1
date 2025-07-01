From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Tue, 01 Jul 2025 14:53:39 +0000
Message-ID: <410912.rc2177828294@nixpkgs.nixlore.dev>
In-Reply-To: <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2177828294
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -625,37 +658,138 @@ in
> [...]
> +          }) (attrsToList cfg.mailPlugins.perProtocol)
> +        )
> +      )
> +      // (
> +        # these options differ quite a bit between 2.3 and 2.4, which is why they were split up here
> +        if versionAtLeast cfg.package.version "2.4" then
> +          {
> +            mail_home = mkDefault "/var/spool/mail/%{user}";

```suggestion
            mail_driver = mkDefault "maildir";
            mail_path = mkDefault "/var/spool/mail/%{user}";
```

mail_home should be mail_path, maildir is also the default for 2.3.
