From: "profetia" <profetia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tomlplusplus: add header-only option and alias for toml++
Date: Mon, 29 Sep 2025 18:44:05 +0000
Message-ID: <396842.rc2388913248@nixpkgs.nixlore.dev>
In-Reply-To: <396842.rc2385000285@nixpkgs.nixlore.dev>
References: <396842@nixpkgs.nixlore.dev> <396842.rc2385000285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396842#discussion_r2388913248
X-GitHub-Login: profetia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomlplusplus/package.nix b/pkgs/by-name/to/tomlplusplus/package.nix
> @@ -44,10 +47,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      [        
> +        "-Dcompile_library=false"
> +      ]
> +    else
> +      [
> +        "-Dbuild_tests=${lib.boolToString finalAttrs.finalPackage.doCheck}"
> +        "-Dbuild_examples=true"
> +      ];

Fixed. Thank you!
