From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Thu, 29 May 2025 16:28:20 +0000
Message-ID: <410912.rc2114316994@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2114301182@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2114301182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2114316994
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -106,121 +96,67 @@ let
> [...]
> +    if (v == null) then
> +      ""
> +    else if isInt v then
> +      toOption indent n (toString v)
> +    else if isBool v then
> +      toOption indent n (yesOrNo v)
> +    else if isString v then
> +      toOption indent n v

Reading https://doc.dovecot.org/2.3/configuration_manual/config_file I'm struggling to find an explicit mention of how quoted vs unquoted strings are handled, but it seems they may be a more robust way of ensuring nix string values are interpreted "as-is" by dovecot.
