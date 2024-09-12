From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add pam_rssh support
Date: Thu, 12 Sep 2024 23:29:17 +0000
Message-ID: <336609.rc1757711892@nixpkgs.nixlore.dev>
In-Reply-To: <336609.patch.972976d903bb@nixpkgs.nixlore.dev>
References: <336609@nixpkgs.nixlore.dev> <336609.patch.972976d903bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336609#discussion_r1757711892
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1512,16 +1577,30 @@ in
> [...]
>          Specifying user-writeable files there result in an insecure configuration:
>          a malicious process can then edit such an authorized_keys file and bypass the ssh-agent-based authentication.
>          See https://github.com/NixOS/nixpkgs/issues/31611
> +      '' ++ lib.optional
> +      (with config.security.pam.rssh;
> +        enable && settings.auth_key_file or null != null && settings.authorized_keys_command or null != null) ''
> +        config.security.pam.rssh.settings.auth_key_file will be ignored as
> +        pam.security.pam.rssh.settings.authorized_keys_command has been specified.

nit: typo

```suggestion
        config.security.pam.rssh.settings.authorized_keys_command has been specified.
```

Also, maybe we should strip the `config` everywhere in documentation and error messages, since it can be assumed as the options root.
