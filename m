From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 11:56:07 +0000
Message-ID: <346043.rc1786094850@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.6a54c7f6c92d@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.6a54c7f6c92d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786094850
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/update-source-releases.sh b/pkgs/os-specific/darwin/apple-source-releases/update-source-releases.sh
> @@ -0,0 +1,85 @@
> [...]
> +declare -a packages=(
> +    $(
> +        for file in "$pkgdir"/*; do
> +            pkg=$(basename "$file" ".nix")
> +            test ! "${ignoredPackages[$pkg]-}" && echo "$pkg"
> +        done
> +    )
> +)

https://www.shellcheck.net/wiki/SC2207 – we should be able to use `mapfile` here.
