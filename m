From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghciwatch: init at 0.5.10
Date: Wed, 01 May 2024 23:43:28 +0000
Message-ID: <308276.rc1586926172@nixpkgs.nixlore.dev>
In-Reply-To: <308276.patch.146620937748@nixpkgs.nixlore.dev>
References: <308276@nixpkgs.nixlore.dev> <308276.patch.146620937748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308276#discussion_r1586926172
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghciwatch/package.nix b/pkgs/by-name/gh/ghciwatch/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  cargoHash = "sha256-og7S3W+DCBlFIvKLZghLT+msBLnS1o7Rea7v2VPsDYA=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.CoreFoundation
> +    darwin.apple_sdk.frameworks.CoreServices
> +  ];
> +
> +  # integration tests are not run but the macros need this variable to be set

any reason why they can't be run? i think you might want the passthru.tests pattern if it's that you don't want to depend on ghc in your derivation. 

agree with @9999years above that it probably shouldn't be run in the derivation itself but we would like to at least run them when doing updates to make sure our stuff isn't aggressively broken imo, so passthru.tests might be the way
