From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Tue, 27 May 2025 10:31:51 +0000
Message-ID: <410912.rc2108830239@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2107806459@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2107806459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2108830239
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -272,22 +206,215 @@ let
> [...]
> +            in
> +            orig // { inherit merge; };
> +
> +          section = submodule' (
> +            { name, ... }:
> +            let
> +              # splits name on the first space
> +              splits = builtins.match "([^ ]+) (.+)" name;

Will that work here, since this actually uses different characters than the original in the escaped name? It does use backslashes, but I assume for every character in the list, escape just prepends a backslash and otherwise keeps the character.
