From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Wed, 01 Jan 2025 15:20:03 +0000
Message-ID: <369283.rc1900417178@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1899665165@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1899665165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1900417178
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/typst-packages/cetz.nix b/pkgs/development/typst-packages/cetz.nix
> @@ -0,0 +1,35 @@
> [...]
> +    file
> +    perl
> +  ];
> +
> +  buildPhase = ''
> +    patchShebangs scripts/package
> +    HOME=$(pwd) just install
> +  '';

Thanks for your review! The package builder now simply moves all files in the home directory to the desired output directory. Any typst package that requires a build phase to generate typst scripts (e.g., cetz) can override `buildPhase` (as the package builder does nothing in `buildPhase`) and should make sure the resulting typst scripts locates in the home directory (using `preInstall` hook).
