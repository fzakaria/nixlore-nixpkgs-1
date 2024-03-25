From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Mon, 25 Mar 2024 16:52:12 +0000
Message-ID: <287609.rc1537913662@nixpkgs.nixlore.dev>
In-Reply-To: <287609.patch.f61e189ad369@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.patch.f61e189ad369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1537913662
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/override-sdk.nix b/pkgs/stdenv/darwin/override-sdk.nix
> @@ -0,0 +1,412 @@
> [...]
> +              mkdir "''${!outputName}/nix-support"
> +
> +              for file in "$targetPath"/*; do
> +                fileName=$(basename "$file")
> +                targetFile="''${!outputName}/nix-support/$fileName"
> +
> +                sed -f "$dependenciesPath" < "$file" > "$targetFile"
> +                if cmp -s "$file" "$targetFile"; then

No way to avoid the potentially unnecessary copy? By grepping for the substitution patterns or using GNU sed's `w` command and checking the changelog is empty?
