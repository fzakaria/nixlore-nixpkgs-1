From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Mon, 26 May 2025 23:25:09 +0000
Message-ID: <410912.rc2107916414@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2107806459@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2107806459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2107916414
X-GitHub-Login: MattSturgeon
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

If it uses backslash escapes, we should be able to use `lib.strings.escape`.

E.g. `escape [ "/" "+" "." ] name`.

As above, this should be done while serialising. The option value should not be escaped.
