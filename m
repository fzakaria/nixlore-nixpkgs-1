From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbx: 0.8.18 -> 0.8.19, fix
Date: Thu, 13 Mar 2025 20:00:02 +0000
Message-ID: <387872.rc1994225828@nixpkgs.nixlore.dev>
In-Reply-To: <387872.patch.a75eb90fd8dc@nixpkgs.nixlore.dev>
References: <387872@nixpkgs.nixlore.dev> <387872.patch.a75eb90fd8dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387872#discussion_r1994225828
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbx/package.nix b/pkgs/by-name/db/dbx/package.nix
> @@ -1,39 +1,89 @@
> [...]
> +    # In newer versions of typer, `callback` does not accept the 'name' argument anymore.
> +    + ''
> +      substituteInPlace src/dbx/cli.py \
> +        --replace-fail 'name="dbx",' ""
> +    ''
> +    # Fixes: TypeError: 'NoneType' object is not iterable
> +    + ''
> +      substituteInPlace src/dbx/utils/common.py \

```suggestion
  postPatch = ''
    # Probably a typo
    substituteInPlace src/dbx/custom.py \
      --replace-fail "_make_rich_rext" "_make_rich_text"

    # dbx pins an old version of typer.
    # In newer versions of typer, `callback` does not accept the 'name' argument anymore.
    substituteInPlace src/dbx/cli.py \
      --replace-fail 'name="dbx",' ""

    # Fixes: TypeError: 'NoneType' object is not iterable
    substituteInPlace src/dbx/utils/common.py \
```
