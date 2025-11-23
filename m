From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beekeeper-studio: 5.3.4 -> 5.5.3, add darwin support
Date: Sun, 23 Nov 2025 01:41:26 +0000
Message-ID: <416866.rc2553693524@nixpkgs.nixlore.dev>
In-Reply-To: <416866.patch.a97bbb6fe092@nixpkgs.nixlore.dev>
References: <416866@nixpkgs.nixlore.dev> <416866.patch.a97bbb6fe092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416866#discussion_r2553693524
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beekeeper-studio/package.nix b/pkgs/by-name/be/beekeeper-studio/package.nix
> @@ -86,23 +95,42 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        ''
> +          cat > "$out/bin/beekeeper-studio" << EOF
> +          #!${runtimeShell}
> +          open -na "$out/Applications/Beekeeper Studio.app" --args "\$@"
> +          EOF
> +          chmod +x "$out/bin/beekeeper-studio"
> +        ''
> +    )}

```suggestion
  ''
  + lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
    mkdir -p "$out/Applications" "$out/bin"
    cp -R . "$out/Applications/Beekeeper Studio.app"

    # Create a launcher script to run from the command line
    cat > "$out/bin/beekeeper-studio" << EOF
    #!${runtimeShell}
    open -na "$out/Applications/Beekeeper Studio.app" --args "\$@"
    EOF
    chmod +x "$out/bin/beekeeper-studio" 
  ''
  + ''
```
