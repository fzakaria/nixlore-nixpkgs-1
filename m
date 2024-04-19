From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mycelium: 0.5.0 -> 0.5.1
Date: Fri, 19 Apr 2024 18:03:32 +0000
Message-ID: <305341.rc1572731620@nixpkgs.nixlore.dev>
In-Reply-To: <305341.rc1572727691@nixpkgs.nixlore.dev>
References: <305341@nixpkgs.nixlore.dev> <305341.rc1572727691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305341#discussion_r1572731620
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mycelium/package.nix b/pkgs/by-name/my/mycelium/package.nix
> @@ -28,6 +29,12 @@ rustPlatform.buildRustPackage rec {
>      darwin.apple_sdk.frameworks.SystemConfiguration
>    ];
>  
> +  env = {
> +    OPENSSL_NO_VENDOR = 1;

I added an item to my to-do list to check if we can easily replace that with rustls. But yeah I don't think we should block on this. 
Not sure if the current expression will build correctly on Darwin, I don't have much experience with these things on Darwin.
