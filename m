From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Mon, 26 May 2025 14:04:17 +0000
Message-ID: <410912.rc2107424158@nixpkgs.nixlore.dev>
In-Reply-To: <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2107424158
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -828,8 +799,8 @@ in
>        // optionalAttrs (cfg.group == "dovecot2") {
>          dovecot2.gid = config.ids.gids.dovecot2;
>        }
> -      // optionalAttrs (cfg.createMailUser && cfg.mailGroup != null) {
> -        ${cfg.mailGroup} = { };
> +      // optionalAttrs (cfg.settings ? mail_gid && cfg.settings.mail_gid != null && cfg.createMailUser) {

```suggestion
      // optionalAttrs (cfg.settings.mail_gid or null != null && cfg.createMailUser) {
```

A bit less repetitive. (also above for mail_uid and mail_gid)
