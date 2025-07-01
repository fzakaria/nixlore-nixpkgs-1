From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Tue, 01 Jul 2025 14:39:33 +0000
Message-ID: <410912.rc2177789701@nixpkgs.nixlore.dev>
In-Reply-To: <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2177789701
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -625,37 +658,138 @@ in
> [...]
> +      }
> +      // optionalAttrs (cfg.mailPlugins.perProtocol != { } || cfg.mailPlugins.globally.enable != [ ]) (
> +        listToAttrs (
> +          map (m: {
> +            name = "protocol ${elemAt (splitString "." m.name) 0}";
> +            value.mail_plugins = "$mail_plugins ${
> +              concatStringsSep " " (m.value.enable ++ cfg.mailPlugins.globally.enable)
> +            }";

in 2.4, mail_plugins can be an attrset, and $mail_plugins doesn’t get expanded to anything. I’d just forbid it there since there’s no reason to not use settings directly. Not sure about the global ones.

```
protocol lmtp {
  mail_plugins {
    sieve = yes
  }
}
```
