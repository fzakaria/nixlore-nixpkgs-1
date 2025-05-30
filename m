From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: package build-time tools separately
Date: Fri, 30 May 2025 02:18:33 +0000
Message-ID: <404040.rc2115029928@nixpkgs.nixlore.dev>
In-Reply-To: <404040.patch.962525c1e7e7@nixpkgs.nixlore.dev>
References: <404040@nixpkgs.nixlore.dev> <404040.patch.962525c1e7e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404040#discussion_r2115029928
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
> @@ -186,294 +186,343 @@ let
> [...]
> +        "-DWITH_TEXTUREPACKER=${lib.getExe texturePacker}"
> +        # When wrapped KODI_HOME will likely contain symlinks to static assets
> +        # that Kodi's built in webserver will cautiously refuse to serve up
> +        # (because their realpaths are outside of KODI_HOME and the other
> +        # whitelisted directories). This adds the entire nix store to the Kodi
> +        # webserver whitelist to avoid this problem.
> +        "-DKODI_WEBSERVER_EXTRA_WHITELIST=${builtins.storeDir}"
> +      ]

```suggestion
        # When wrapped KODI_HOME will likely contain symlinks to static assets
        # that Kodi's built in webserver will cautiously refuse to serve up
        # (because their realpaths are outside of KODI_HOME and the other
        # whitelisted directories). This adds the entire nix store to the Kodi
        # webserver whitelist to avoid this problem.
        "-DKODI_WEBSERVER_EXTRA_WHITELIST=${builtins.storeDir}"
      ] ++ lib.optionals (!stdenv.hostPlatform.canExecute stdenv.buildPlatform) [
        "-DWITH_TEXTUREPACKER=${lib.getExe texturePacker}"
      ]
```

the PR as-is cross compiles correctly, but breaks native compilation, e.g. `nix-build -A kodi` on x86_64-linux. Kodi sees we've already built `TexturePacker` for x86_64, so decides not to build/install it, and so the `find | grep TexturePacker` check you added further down fails.

the easy fix is to provide `-DWITH_TEXTUREPACKER=...` _only_ when cross compiling. then the toplevel kodi package will always create `$out/bin/TexturePacker`.
