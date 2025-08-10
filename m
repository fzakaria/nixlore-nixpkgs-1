From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Sun, 10 Aug 2025 13:06:52 +0000
Message-ID: <410912.rc2265277641@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2177789701@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2177789701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2265277641
X-GitHub-Login: Jappie3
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

I've added an assertion to check for v2.4 & cfg.mailPlugins (which includes both the per-protocol & global options)
