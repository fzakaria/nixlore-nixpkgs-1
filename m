From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Fri, 29 Mar 2024 11:53:02 +0000
Message-ID: <287609.rc1544423630@nixpkgs.nixlore.dev>
In-Reply-To: <287609.patch.f61e189ad369@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.patch.f61e189ad369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1544423630
X-GitHub-Login: toonn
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

Would it be worth keeping track of whether any file ever differs from the sourceFile here? In the event that happens we can replace the entire package with a single symlink to the source package.
