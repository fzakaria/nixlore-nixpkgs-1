From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Mon, 26 May 2025 20:21:06 +0000
Message-ID: <410912.rc2107824033@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2107806459@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2107806459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2107824033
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

> oh wow good catch... yeah that's going to complicate the splitting logic quite a bit

It should only be relevant in the config printer (formatKeyValue), not here. You don't need to implement the *parsing* logic, just the formatting so Dovecot's parser reads it as intendedn. This can stay as-is.

SETTINGS_SEPARATOR is "/", and a "," should be represented as "\\+" instead of "+". And it looks like an empty name should get escaped as "\\." if you want to handle that (or you don't have to as it is right now). Other than that, that looks right.
