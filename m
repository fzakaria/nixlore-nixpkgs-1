From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Tue, 03 Jun 2025 22:11:15 +0000
Message-ID: <410912.rc2125017846@nixpkgs.nixlore.dev>
In-Reply-To: <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2125017846
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -272,22 +210,195 @@ let
> [...]
> +                  name
> +                else
> +                  last (dropEnd 3 options._module.args.loc);
> +
> +              # split name' on the first space
> +              splits = builtins.match "([^ ]+) +(.+)" name';
> +              typeDefault = if splits == null then name' else builtins.elemAt splits 0;
> +              nameDefault = if splits == null then null else builtins.elemAt splits 1;

As per https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2107806459, should we drop the ` +` ?

```suggestion
              # split name' on the first space
              splits = builtins.match "([^ ]+) (.+)" name';
              typeDefault = if splits == null then name' else builtins.elemAt splits 0;
              nameDefault = if splits == null then null else builtins.elemAt splits 1;
```
