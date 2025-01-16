From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor -> add platforms
Date: Thu, 16 Jan 2025 02:40:15 +0000
Message-ID: <373494.rc1917585302@nixpkgs.nixlore.dev>
In-Reply-To: <373494.patch.794bcfa10244@nixpkgs.nixlore.dev>
References: <373494@nixpkgs.nixlore.dev> <373494.patch.794bcfa10244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373494#discussion_r1917585302
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -72,9 +101,21 @@ stdenvNoCC.mkDerivation {
> [...]
> +      fi
> +      version="$linuxVersion"
> +
> +      linuxFilename="$(echo "$latestLinux" | yq -r '.files[] | .url | select(. | endswith(".AppImage"))')"
> +      linuxStem="$(echo "$linuxFilename" | sed -E s/^\(cursor-.+-build-.*\)-.+$/\\1/)"
> +
> +      darwinFilename="$(echo "$latestDarwin" | yq -r '.files[] | .url | select(. | endswith(".dmg"))')"
> +      darwinStem="$(echo "$darwinFilename" | sed -E s/^\(Cursor.+-Build.*\)-.+$/\\1/)"

```suggestion
      darwinStem="$(echo "$darwinFilename" | sed -E s/^\(Cursor.+Build.*\)-.+$/\\1/)"
```

There's no `-` before Build in the file name, just an encoded space `%20`
