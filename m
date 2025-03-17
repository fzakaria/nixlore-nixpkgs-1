From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] universal-android-debloater: 1.1.0 -> 1.1.2; modernize derivation
Date: Mon, 17 Mar 2025 07:40:17 +0000
Message-ID: <390269.rc1998109645@nixpkgs.nixlore.dev>
In-Reply-To: <390269.rc1997738655@nixpkgs.nixlore.dev>
References: <390269@nixpkgs.nixlore.dev> <390269.rc1997738655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390269#discussion_r1998109645
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/universal-android-debloater/package.nix b/pkgs/by-name/un/universal-android-debloater/package.nix
> @@ -42,39 +44,44 @@ rustPlatform.buildRustPackage rec {
> [...]
> +        xorg.libXcursor
> +        xorg.libXi
> +        xorg.libXrandr
> +      ]
> +    } --suffix PATH : ${lib.makeBinPath [ android-tools ]}
>    '';
>  
> +  checkFlags = [ "--skip=core::config::tests::test_load_configuration_file" ];

It could also be related to test parallelism, if it expects the file to be there from a previous test.
