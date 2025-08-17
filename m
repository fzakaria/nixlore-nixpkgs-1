From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex-htpc: init at 1.71.1
Date: Sun, 17 Aug 2025 21:59:15 +0000
Message-ID: <400661.rc2281035461@nixpkgs.nixlore.dev>
In-Reply-To: <400661.patch.05d1ce858b12@nixpkgs.nixlore.dev>
References: <400661@nixpkgs.nixlore.dev> <400661.patch.05d1ce858b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400661#discussion_r2281035461
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plex-htpc/package.nix b/pkgs/by-name/pl/plex-htpc/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +    # db files should have write access.
> +    chmod --recursive 750 "$PLEX_DB"
> +
> +    # These environment variables sometimes silently cause plex to crash.
> +    unset QT_QPA_PLATFORM QT_STYLE_OVERRIDE
> +
> +    set -o allexport
> +    ${lib.toShellVars extraEnv}

Does it make sense to disable auto-export after `extraEnv` is exported?

```suggestion
    set -o allexport
    ${lib.toShellVars extraEnv}
    set +o allexport
```
