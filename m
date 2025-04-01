From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 01 Apr 2025 23:09:44 +0000
Message-ID: <388463.rc2023787950@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2023787950
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -631,30 +587,118 @@ in
> [...]
> +      settings =
> +        {
> +          base_dir = mkDefault baseDir;
> +          sendmail_path = mkDefault "/run/wrappers/bin/sendmail";
> +          mail_plugin_dir = mkDefault "/run/current-system/sw/lib/dovecot/modules";
> +          mail_path = mkDefault "maildir:/var/spool/mail/%u";
> +          mail_uid = mkIf (cfg.mailUser != null) (mkDefault cfg.mailUser);
> +          mail_gid = mkIf (cfg.mailGroup != null) (mkDefault cfg.mailGroup);

```suggestion
          mail_uid = mkIf (cfg.mailUser != null) cfg.mailUser;
          mail_gid = mkIf (cfg.mailGroup != null) cfg.mailGroup;
```
They should not be desynced. In fact, I'd go further and allow nulls in cfg.settings and then have

```suggestion
          mail_uid = cfg.mailUser;
          mail_gid = cfg.mailGroup;
```
