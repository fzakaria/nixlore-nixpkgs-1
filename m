From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages: replace custom installPhase with buildPostgresqlExtension helper
Date: Sun, 27 Oct 2024 08:30:28 +0000
Message-ID: <344039.rc1818010813@nixpkgs.nixlore.dev>
In-Reply-To: <344039.rc1781278844@nixpkgs.nixlore.dev>
References: <344039@nixpkgs.nixlore.dev> <344039.rc1781278844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344039#discussion_r1818010813
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/buildPostgresExtension.nix b/pkgs/servers/sql/postgresql/buildPostgresExtension.nix
> @@ -0,0 +1,124 @@
> [...]
> +          rm -r "$out${postgresql.doc}"
> +      fi
> +
> +      if [[ -d "$out${postgresql.man}" ]]; then
> +          mkdir -p "''${man:-$out}"
> +          cp -alt "''${man:-$out}" "$out${postgresql.man}"/*
> +          rm -r "$out${postgresql.man}"
> +      fi

I thought about generalizing this again - and I don't think we need to, because of this snippet:

```nix
        if [[ -d "$out/nix/store" ]]; then
            if ! rmdir "$out/nix/store" "$out/nix"; then
              find "$out/nix"
              nixErrorLog 'Found left-overs in $out/nix/store, make sure to move them into $out properly.'
              exit 1
            fi
        fi
```

Adding a new postgresql output (and using it via some extension install) would leave those files in `$out/nix/store` - and then the script would bark at you anyway to remind you to add that output here, too.

Edit: While generalizing this would remove duplication, I fear it would also make it harder to read / understand. So I think we're better off with leaving it as is.
