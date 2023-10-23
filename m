From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] flutter: Construct SDK from Git repository + `flutter precache`
Date: Mon, 23 Oct 2023 13:56:12 +0000
Message-ID: <262789.rc1368723212@nixpkgs.nixlore.dev>
In-Reply-To: <262789.patch.9e046794a8a9@nixpkgs.nixlore.dev>
References: <262789@nixpkgs.nixlore.dev> <262789.patch.9e046794a8a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262789#discussion_r1368723212
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix b/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix
> @@ -41,6 +41,14 @@ runCommand "flutter-artifacts-${platform}"
> [...]
> -  HOME="$NIX_BUILD_TOP" FLUTTER_CACHE_DIR="$out" flutter precache -v '--${platform}' ${builtins.concatStringsSep " " (map (p: "'--no-${p}'") (lib.remove platform platforms))}
> +  export FLUTTER_ROOT="$NIX_BUILD_TOP"
> +  lndir -silent '${flutter'}' "$FLUTTER_ROOT"
> +  rm -rf "$FLUTTER_ROOT/bin/cache"
> +  mkdir "$FLUTTER_ROOT/bin/cache"
> +
> +  HOME="$(mktemp -d)" flutter precache -v '--${platform}' ${builtins.concatStringsSep " " (map (p: "'--no-${p}'") (lib.remove platform platforms))}
> +  rm -r "$FLUTTER_ROOT/bin/cache/lockfile"

after `move-cache.patch`, this should be removed. (since the lockfile will be in ~/.cache)
