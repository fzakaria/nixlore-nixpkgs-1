From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPgrxExtension: allow --package flag in cargo pgrx package
Date: Thu, 05 Dec 2024 21:44:07 +0000
Message-ID: <362172.rc1872195588@nixpkgs.nixlore.dev>
In-Reply-To: <362172.patch.47e7ffae7235@nixpkgs.nixlore.dev>
References: <362172@nixpkgs.nixlore.dev> <362172.patch.47e7ffae7235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362172#discussion_r1872195588
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
> @@ -51,13 +51,13 @@
>  , buildType ? "release"
>  , buildFeatures ? [ ]
>  , cargoBuildFlags ? [ ]
> +, cargoPackageFlags ? [ ]

Uhm, now I'm confused. I didn't see that we already have cargoBuildFlags here. Those seem to be passed to `PGRX_BUILD_FLAGS`.

Does passing `--package xxx` to cargoBuildFlags not work? Do we need another argument?
