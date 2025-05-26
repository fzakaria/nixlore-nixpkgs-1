From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Mon, 26 May 2025 19:54:53 +0000
Message-ID: <410912.rc2107806459@nixpkgs.nixlore.dev>
In-Reply-To: <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2107806459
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

```suggestion
              splits = builtins.match "([^ ]+) +(.+)" name;
```

see https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2107669499. On second thought, not sure if we *should* do this since it makes keys `a b` and `a  b` map to the same section in the config.

For the current code to not do the same though in the end, it would have to implement escaping in the config printer though ([function settings_section_escape in settings-parser.c](https://github.com/dovecot/core/blob/42864e4182c7bfe2931fdf888f3cb4ba77953dee/src/lib-settings/settings-parser.c#L1153)). Maybe a good idea to implement this because sometimes the section name is interpreted so you might want some of those special chars in the name.
