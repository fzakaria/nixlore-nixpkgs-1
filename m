From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-desktop: add libdrm to buildFHSEnv, update sqlite write permissions
Date: Tue, 17 Dec 2024 23:02:40 +0000
Message-ID: <357108.rc1889351084@nixpkgs.nixlore.dev>
In-Reply-To: <357108.patch.e1a323aaf847@nixpkgs.nixlore.dev>
References: <357108@nixpkgs.nixlore.dev> <357108.patch.e1a323aaf847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357108#discussion_r1889351084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
> @@ -136,6 +140,18 @@ buildFHSEnv {
> [...]
> +    PLEX_DB="$HOME/.local/share/plex/Plex Media Server/Plug-in Support/Databases"
> +    if [[ ! -d "$PLEX_DB" ]]; then
> +      mkdir -p "$PLEX_DB"
> +      cp "${plex-desktop}/resources/com.plexapp.plugins.library.db" "$PLEX_DB"
> +      chmod --recursive a+rw "$PLEX_DB"
> +    fi
> +
> +    # Future db files should also have write access.

```suggestion
    fi

    # db file should always have write access
```
