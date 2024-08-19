From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runiq: add workarounds for building with Rust 1.80.0
Date: Mon, 19 Aug 2024 14:18:35 +0000
Message-ID: <335826.rc1721870735@nixpkgs.nixlore.dev>
In-Reply-To: <335826.patch.aece3b2d010d@nixpkgs.nixlore.dev>
References: <335826@nixpkgs.nixlore.dev> <335826.patch.aece3b2d010d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335826#discussion_r1721870735
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/runiq/default.nix b/pkgs/tools/text/runiq/default.nix
> @@ -15,6 +15,9 @@ rustPlatform.buildRustPackage rec {
>      darwin.apple_sdk.frameworks.Security
>    ];
>  
> +  cargoBuildFlags = [ "-Z avoid-dev-deps" ];

I don't know if this is good enough, but please add a comment here to indicate the intention.
