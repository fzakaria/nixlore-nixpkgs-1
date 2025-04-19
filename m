From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalker: fix build by patching cargo lock
Date: Sat, 19 Apr 2025 13:00:44 +0000
Message-ID: <400068.rc2051471754@nixpkgs.nixlore.dev>
In-Reply-To: <400068.patch.88c60571f5cf@nixpkgs.nixlore.dev>
References: <400068@nixpkgs.nixlore.dev> <400068.patch.88c60571f5cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400068#discussion_r2051471754
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kalker/package.nix b/pkgs/by-name/ka/kalker/package.nix
> @@ -19,7 +19,17 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    # Fixes build issue by just running cargo update
> +    # Can be removed when this is merged and a new release is published
> +    (fetchpatch {
> +      name = "bump_cargo_deps";
> +      url = "https://github.com/PaddiM8/kalker/pull/167.patch";
> +      sha256 = "sha256-XT8jXTMIMOFw8OieoQM7IkUqw3SDi1c9eE1cD15BI9I=";
> +    })
> +  ];

Please include the patch instead of fetching it. https://github.com/NixOS/nixpkgs/tree/master/pkgs#patches
