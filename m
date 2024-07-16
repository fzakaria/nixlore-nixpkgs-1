From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plex-desktop: init at 1.96.0
Date: Tue, 16 Jul 2024 16:19:39 +0000
Message-ID: <323397.rc1679709338@nixpkgs.nixlore.dev>
In-Reply-To: <323397.rc1679057934@nixpkgs.nixlore.dev>
References: <323397@nixpkgs.nixlore.dev> <323397.rc1679057934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323397#discussion_r1679709338
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +    '';
> +
> +    runScript = writeShellScript "plex-desktop.sh" ''
> +      # Widevine won't download unless this directory exists.
> +      mkdir -p $HOME/.cache/plex/
> +
> +      set -o allexport
> +      LD_LIBRARY_PATH=:${plex-desktop}:${plex-desktop}/lib:${plex-desktop}/usr/lib/x86_64-linux-gnu:${lib.makeLibraryPath [ libglvnd-1_4_0 ]}"''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"

Unsure exactly when using ${plex-desktop} for library paths is acceptable, so I've replaced both ${plex-desktop}/lib and ${plex-desktop}/usr/lib with:

```
PLEX_USR_PATH=${lib.makeSearchPath "usr/lib/x86_64-linux-gnu"  [ plex-desktop ]}
...
LD_LIBRARY_PATH=${lib.makeLibraryPath [ plex-desktop libglvnd-1_4_0 ]}:$PLEX_USR_PATH
LIBGL_DRIVERS_PATH=$PLEX_USR_PATH/dri
```
