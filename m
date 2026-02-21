From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal-desktop: init at 8.0.0
Date: Sat, 21 Feb 2026 11:39:06 +0000
Message-ID: <360039.rc2836110806@nixpkgs.nixlore.dev>
In-Reply-To: <360039.patch.61c64f9bb91d@nixpkgs.nixlore.dev>
References: <360039@nixpkgs.nixlore.dev> <360039.patch.61c64f9bb91d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360039#discussion_r2836110806
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cabal-desktop/package.nix b/pkgs/by-name/ca/cabal-desktop/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +      lib.makeLibraryPath [
> +        libudev0-shim
> +        gcc-unwrapped
> +      ]
> +    })
> +    # Correct desktop file `Exec`
> +    substituteInPlace $out/share/applications/cabal-desktop.desktop \
> +      --replace-fail "/opt/Cabal/cabal-desktop" "$out/bin/cabal-desktop"

See https://github.com/NixOS/nixpkgs/issues/308324

```suggestion
      --replace-fail "/opt/Cabal/cabal-desktop" "cabal-desktop"
```
