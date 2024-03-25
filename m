From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Mon, 25 Mar 2024 20:40:09 +0000
Message-ID: <287609.rc1538208567@nixpkgs.nixlore.dev>
In-Reply-To: <287609.rc1537891165@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.rc1537891165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1538208567
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/override-sdk.nix b/pkgs/stdenv/darwin/override-sdk.nix
> @@ -0,0 +1,412 @@
> [...]
> +            # `nix-support` is special-cased because any propagated inputs need their
> +            # SDK frameworks replaced with those from the requested SDK.
> +            if [ "$targetName" == "nix-support" ]; then
> +              mkdir "''${!outputName}/nix-support"
> +
> +              for file in "$targetPath"/*; do
> +                fileName=$(basename "$file")
> +                targetFile="''${!outputName}/nix-support/$fileName"

Good catch. It is not guaranteed. ruby-modules puts files in `nix-support/gem-meta`.
