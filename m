From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swc: 0.91.69 -> 0.91.369
Date: Mon, 19 Aug 2024 14:04:34 +0000
Message-ID: <335823.rc1721848939@nixpkgs.nixlore.dev>
In-Reply-To: <335823.patch.a2e3831d1d7c@nixpkgs.nixlore.dev>
References: <335823@nixpkgs.nixlore.dev> <335823.patch.a2e3831d1d7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335823#discussion_r1721848939
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/swc/default.nix b/pkgs/development/tools/swc/default.nix
> @@ -15,12 +15,10 @@ rustPlatform.buildRustPackage rec {
> [...]
>      inherit version;
> -    hash = "sha256-8zbxE1qkEWeSYt2L5PElZeJPRuK4Yiooy8xDmCD/PYw=";
> +    hash = "sha256-6n6zHMV87h1kmjzEmdE86/toHI99q2HO1EEGHUE9sg8=";
>    };
>  
> -  cargoHash = "sha256-kRsRUOvDMRci3bN5NfhiLCWojNkSuLz3K4BfKfGYc7g=";
> -
> -  buildFeatures = [ "swc_core/plugin_transform_host_native" ];

Package no longer builds with this. I traced it back to some Cargo.toml changes [here](https://github.com/swc-project/swc/commit/f717cf21cc1cea5e30e87c4d08861daadb25ab14#diff-4de2b397cbfaf8a35cc364b6a40e18997477ae769f731aeb3b710ec7761b504fR17), although I'm not 100% sure about the root cause. But the build succeeds now with the default features.
