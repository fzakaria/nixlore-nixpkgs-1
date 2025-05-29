From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Thu, 29 May 2025 17:40:20 +0000
Message-ID: <410912.rc2114446952@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2114321350@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2114321350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2114446952
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -106,121 +96,67 @@ let
> [...]
> +    "${i}${toString n} = ${v}";
> +
> +  formatKeyValue =
> +    indent: n: v:
> +    if (v == null) then
> +      ""
> +    else if isInt v then
> +      toOption indent n (toString v)

only ints iirc, I've never seen any floats

https://doc.dovecot.org/2.4.0/core/settings/types.html also doesn't list floats
