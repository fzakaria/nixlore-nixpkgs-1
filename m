From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Fri, 29 Mar 2024 12:28:31 +0000
Message-ID: <287609.rc1544455939@nixpkgs.nixlore.dev>
In-Reply-To: <287609.rc1544423630@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.rc1544423630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1544455939
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/override-sdk.nix b/pkgs/stdenv/darwin/override-sdk.nix
> @@ -0,0 +1,437 @@
> [...]
> +              for original in "''${!replacements[@]}"; do
> +                substituteInPlace "$targetFile" \
> +                  --replace-quiet "$original" "''${replacements[$original]}"
> +              done
> +              if cmp -s "$sourceFile" "$targetFile"; then
> +                rm "$targetFile"
> +                ln -s "$sourceFile" "$targetFile"
> +              fi

When `replacements` is generated in nix, any replacements that match the original are filtered out. If that results in an empty set, then the build is skipped.

By the time the build is being run, it should find at least one replacement. If it doesn’t find any, that would mean a package has propagated inputs that are not recorded in (at least) `$out/nix-support/*propagated*`.

I don’t know how that would happen because recording propagated inputs done automatically for you. The package would have to do something strange on its own to subvert that.

I could try to detect that situation and turn the package into a symlink back to the original, but I hesitate to make that change without having a test case.
