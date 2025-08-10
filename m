From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Sun, 10 Aug 2025 11:06:24 +0000
Message-ID: <410912.rc2265232465@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2177828294@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2177828294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2265232465
X-GitHub-Login: Jappie3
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

ok counterargument: the following config:
```
mail_home = "/var/vmail/%{user | domain}/%{user | username}";
mail_path = "~/mail";
```
produces the following directory structure:
```
$> tree /var/vmail/jappie.dev/jasper/
/var/vmail/jappie.dev/jasper/
└── mail
    ├── cur
        [...]
    ├── dovecot.index
    ├── dovecot.index.cache
    ├── dovecot.index.log
    ├── dovecot-keywords
    ├── dovecot.list.index
    ├── dovecot.list.index.log
    ├── dovecot.mailbox.log
    ├── dovecot-uidlist
    ├── dovecot-uidvalidity
    ├── dovecot-uidvalidity.67fa43bb
    ├── maildirfolder
    ├── new
    ├── subscriptions
    └── tmp
```
which seems correct? `<domain>/<user>/mail`
