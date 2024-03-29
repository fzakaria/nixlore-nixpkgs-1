From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Fri, 29 Mar 2024 12:08:34 +0000
Message-ID: <287609.rc1544443760@nixpkgs.nixlore.dev>
In-Reply-To: <287609.rc1544423630@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.rc1544423630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1544443760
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

`mkProxyPackage` checks whether `replacements` is empty before building the package (and returns the original package if it is). If it’s non-empty, that means there’s at least one input that will be replaces in `nix-support`.

When the `replacePropagatedInputs` bash function recurses, it tries to replace the folder with a symlink if it contains only symlinks. That is untested due to a lack of packages with propagated inputs in a subfolder.
