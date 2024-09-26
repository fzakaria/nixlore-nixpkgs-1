From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages: replace custom installPhase with buildPostgresqlExtension helper
Date: Thu, 26 Sep 2024 17:25:15 +0000
Message-ID: <344039.rc1777485228@nixpkgs.nixlore.dev>
In-Reply-To: <344039.rc1775986344@nixpkgs.nixlore.dev>
References: <344039@nixpkgs.nixlore.dev> <344039.rc1775986344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344039#discussion_r1777485228
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/buildPostgresExtension.nix b/pkgs/servers/sql/postgresql/buildPostgresExtension.nix
> @@ -0,0 +1,66 @@
> [...]
> +      if [[ -d "$out${postgresql}" ]]; then
> +          cp -arlt "$out" "$out${postgresql}"/*
> +          rm -r "$out${postgresql}"
> +      fi
> +
> +      if [[ -d "$out${postgresql.dev}" ]]; then
> +          mkdir -p "''${dev:-$out}"
> +          cp -arlt "''${dev:-$out}" "$out${postgresql.dev}"/*

> What's the reason for using -t rather than putting the target dir last (after the glob for the sources)?

IIUC this makes it explicit whether the target is a directory (`-t`) or file (`-T`). With the "target last" form, it's not strictly defined. **Iff** there was only a single **file** inside the glob pattern, then I think it would end up as `$out` directly and not as `$out/<file>`.

> Is -t common/known enough that readers will recognize it (I had to look it up), or would it be better to use the "long" option --target-directory?

I found 7 uses of `--target-directory` and 45 of `-t` in `pkgs/`. For `mv` it's 5 / 25. For `install` it's 33 / 1753.

So yeah it's most commonly used for `install`, but I think it's ok to use the short form.
