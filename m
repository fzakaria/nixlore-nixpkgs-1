From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor -> add platforms
Date: Fri, 17 Jan 2025 04:23:10 +0000
Message-ID: <373494.rc1919533450@nixpkgs.nixlore.dev>
In-Reply-To: <373494.patch.794bcfa10244@nixpkgs.nixlore.dev>
References: <373494@nixpkgs.nixlore.dev> <373494.patch.794bcfa10244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373494#discussion_r1919533450
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -72,9 +98,21 @@ stdenvNoCC.mkDerivation {
> [...]
> +
> +      linuxFilename="$(echo "$latestLinux" | yq -r '.files[] | .url | select(. | endswith(".AppImage"))')"
> +      linuxStem="$(echo "$linuxFilename" | sed -E s/^\(cursor-.+-build-.*\)-.+$/\\1/)"
> +
> +      darwinFilename="$(echo "$latestDarwin" | yq -r '.files[] | .url | select(. | endswith(".dmg"))')"
> +      darwinStem="$(echo "$darwinFilename" | sed -E s/^\(Cursor.+Build.*\)-.+$/\\1/)"
>  
>        currentVersion=$(nix-instantiate --eval -E "with import ./. {}; code-cursor.version or (lib.getVersion code-cursor)" | tr -d '"')

I tested and debugged the update script, and rearranged it slightly for performance. Rather than ask you to edit it piecemeal, I would like you to replace the whole script with this:
```sh
 updateScript = writeScript "update.sh" ''
      #!/usr/bin/env nix-shell
      #!nix-shell -i bash -p curl yq coreutils gnused trurl common-updater-scripts
      set -eu -o pipefail
      baseUrl="https://download.todesktop.com/230313mzl4w4u92"
      latestLinux="$(curl -s $baseUrl/latest-linux.yml)"
      latestDarwin="$(curl -s $baseUrl/latest-mac.yml)"
      linuxVersion="$(echo "$latestLinux" | yq -r .version)"
      
      currentVersion=$(nix-instantiate --eval -E "with import ./. {}; code-cursor.version or (lib.getVersion code-cursor)" | tr -d '"')

      if [[ "$linuxVersion" != "$currentVersion" ]]; then
        darwinVersion="$(echo "$latestDarwin" | yq -r .version)"
        if [ "$linuxVersion" != "$darwinVersion" ]; then
          echo "Linux version ($linuxVersion) and Darwin version ($darwinVersion) do not match"
          exit 1
        fi
        version="$linuxVersion"

        linuxFilename="$(echo "$latestLinux" | yq -r '.files[] | .url | select(. | endswith(".AppImage"))' | head -n 1)"
        linuxStem="$(echo "$linuxFilename" | sed -E s/^\(.+build.+\)-[^-]+AppImage$/\\1/)"

        darwinFilename="$(echo "$latestDarwin" | yq -r '.files[] | .url | select(. | endswith(".dmg"))' | head -n 1)"
        darwinStem="$(echo "$darwinFilename" | sed -E s/^\(.+Build[^-]+\)-.+dmg$/\\1/)"


        for platform in ${lib.escapeShellArgs supportedPlatforms}; do
          if [ $platform = "x86_64-linux" ]; then
            url="$baseUrl/$linuxStem-x86_64.AppImage"
          elif [ $platform = "aarch64-linux" ]; then
            url="$baseUrl/$linuxStem-arm64.AppImage"
          elif [ $platform = "x86_64-darwin" ]; then
            url="$baseUrl/$darwinStem-x64.dmg"
          elif [ $platform = "aarch64-darwin" ]; then
            url="$baseUrl/$darwinStem-arm64.dmg"
          else
            echo "Unsupported platform: $platform"
            exit 1
          fi

          url=$(trurl --accept-space "$url")
          hash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "$url")")
          update-source-version code-cursor $version $hash $url --system=$platform --ignore-same-version --source-key="sources.$platform"
        done
      fi
    '';
```

Main changes:
1. Use `trurl` to rewrite the embedded spaces in the Darwin URL (those `%20`s get converted to a space) back to `%20` for use.
2. When getting `latest-{linux,mac}` the `yq` extraction step returns two file paths. This causes the resulting url to be doubled (!). `head -n 1` takes the first of those.
3. Move the `currentVersion` check near the top so the check can exit quickly if no upgrade.
4. Updated the list of required binaries on line 2.

I confirmed this worked by:
1. Editing this file to replace `00.44.11` with `00.44.10` and changing the last character of each hash (before the `=`) to `x`. This now looks like it's referencing an older version. 
2. Running `nix-shell maintainers/scripts/update.nix --argstr package code-cursor --argstr commit false` to run the update script and update the source urls/hashes.
