From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Tue, 01 Jul 2025 14:48:38 +0000
Message-ID: <410912.rc2177814709@nixpkgs.nixlore.dev>
In-Reply-To: <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2177814709
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -625,37 +658,138 @@ in
> [...]
> -    services.dovecot2 = {
> -      protocols =
> -        optional cfg.enableImap "imap" ++ optional cfg.enablePop3 "pop3" ++ optional cfg.enableLmtp "lmtp";
> +    services.dovecot2.settings =
> +      # options shared between 2.3 and 2.4 (mostly)
> +      {
> +        dovecot_config_version = mkIf (versionAtLeast cfg.package.version "2.4") cfg.package.version;
> +        dovecot_storage_version = mkIf (versionAtLeast cfg.package.version "2.4") cfg.package.version;

```suggestion
        dovecot_config_version = mkIf (versionAtLeast cfg.package.version "2.4") (mkDefault cfg.package.version);
        dovecot_storage_version = mkIf (versionAtLeast cfg.package.version "2.4") (mkDefault cfg.package.version);
```
