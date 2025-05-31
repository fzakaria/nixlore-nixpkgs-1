From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: package build-time tools separately
Date: Sat, 31 May 2025 00:28:37 +0000
Message-ID: <404040.rc2116905489@nixpkgs.nixlore.dev>
In-Reply-To: <404040.rc2115029928@nixpkgs.nixlore.dev>
References: <404040@nixpkgs.nixlore.dev> <404040.rc2115029928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404040#discussion_r2116905489
X-GitHub-Login: jmbaur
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

Fixed!
