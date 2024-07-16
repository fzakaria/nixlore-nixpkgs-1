From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plex-desktop: init at 1.96.0
Date: Tue, 16 Jul 2024 09:24:03 +0000
Message-ID: <323397.rc1679058119@nixpkgs.nixlore.dev>
In-Reply-To: <323397.patch.1ee322950d17@nixpkgs.nixlore.dev>
References: <323397@nixpkgs.nixlore.dev> <323397.patch.1ee322950d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323397#discussion_r1679058119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +      # Widevine won't download unless this directory exists.
> +      mkdir -p $HOME/.cache/plex/
> +
> +      set -o allexport
> +      LD_LIBRARY_PATH=:${plex-desktop}:${plex-desktop}/lib:${plex-desktop}/usr/lib/x86_64-linux-gnu:${lib.makeLibraryPath [ libglvnd-1_4_0 ]}"''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
> +      LIBGL_DRIVERS_PATH=${plex-desktop}/usr/lib/x86_64-linux-gnu/dri
> +      ${lib.toShellVars extraEnv}
> +      ${plex-desktop}/Plex.sh

```suggestion
      exec ${plex-desktop}/Plex.sh
```
