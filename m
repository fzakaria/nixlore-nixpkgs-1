From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: Add proper escaping and support for more value types to plugin settings
Date: Sat, 24 Feb 2024 16:40:51 +0000
Message-ID: <286184.rc1501623201@nixpkgs.nixlore.dev>
In-Reply-To: <286184.rc1501049876@nixpkgs.nixlore.dev>
References: <286184@nixpkgs.nixlore.dev> <286184.rc1501049876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286184#discussion_r1501623201
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -1,19 +1,90 @@
> [...]
> +      else if isBool value
> +      then
> +        if value then "yes" else "no"
> +      else if isList value
> +      then
> +        concatMapStringsSep " " mkDovecotValue value
> +      else
> +        abort "mkDovecotValue: value not supported: ${toPretty {} value}"

Think I found abort in the docs somewhere, seen throw elsewhere too, I’ll change it.
