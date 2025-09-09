From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex-htpc: init at 1.71.1
Date: Tue, 09 Sep 2025 15:57:54 +0000
Message-ID: <400661.rc2334102089@nixpkgs.nixlore.dev>
In-Reply-To: <400661.rc2334015879@nixpkgs.nixlore.dev>
References: <400661@nixpkgs.nixlore.dev> <400661.rc2334015879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400661#discussion_r2334102089
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plex-htpc/package.nix b/pkgs/by-name/pl/plex-htpc/package.nix
> @@ -0,0 +1,166 @@
> [...]
> +  '';
> +
> +  runScript = writeShellScript "plex-htpc.sh" ''
> +    # Widevine won't download unless this directory exists.
> +    mkdir -p $HOME/.cache/plex/
> +
> +    # Copy the sqlite plugin database on first run.
> +    PLEX_DB="$HOME/.local/share/plex/Plex Media Server/Plug-in Support/Databases"

Not a stupid question! This is intentional. The HTPC version does create a `.local/share/Plex HTPC`, but it still uses the SQLite DB stored in `.local/share/plex/Plex Media Server/Plug-in Support/Databases`.
