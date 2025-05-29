From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Thu, 29 May 2025 16:55:46 +0000
Message-ID: <410912.rc2114369883@nixpkgs.nixlore.dev>
In-Reply-To: <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2114369883
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -272,22 +208,204 @@ let
> [...]
> +            };
> +        in
> +        attrsOf valueType;
> +      description = ''
> +        Dovecot configuration, see <https://doc.dovecot.org/2.4.0/core/summaries/settings.html#all-dovecot-settings>
> +        for all available options.
> +
> +        Note that you risk overriding values set by the other services.dovecot2.* options if you use them in combination with services.dovecot2.settings.

```suggestion
        Note that you risk overriding values set by the other {option}`services.dovecot2.*` options if you use them in combination with [{option}`services.dovecot2.settings`](#opt-services.dovecot2.settings).
```

Also: should this be [a "proper"  admonition](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#admonitions)? Maybe a "caution"?
