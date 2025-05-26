From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Mon, 26 May 2025 20:13:50 +0000
Message-ID: <410912.rc2107819265@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2107806459@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2107806459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2107819265
X-GitHub-Login: Jappie3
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

oh wow good catch... yeah that's going to complicate the splitting logic quite a bit

if I understand it correctly, it escapes the following characters:

- `=` -> `\e`
- `SETTINGS_SEPARATOR` -> `\s`
- `\` -> `\\`
- ` ` -> `\_`
- `,` -> `+`

so we'll need to split on the first space, leave all other spaces intact and then escape?
