From: "unrooted" <unrooted@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chainsaw 2.9.2 -> 2.10.1
Date: Fri, 29 Nov 2024 01:54:09 +0000
Message-ID: <360011.rc1862831051@nixpkgs.nixlore.dev>
In-Reply-To: <360011.rc1862806953@nixpkgs.nixlore.dev>
References: <360011@nixpkgs.nixlore.dev> <360011.rc1862806953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360011#discussion_r1862831051
X-GitHub-Login: unrooted
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chainsaw/package.nix b/pkgs/by-name/ch/chainsaw/package.nix
> @@ -8,20 +8,18 @@
> [...]
>  
> -  cargoHash = "sha256-1w3DYP69aOphoqbsZIF9aX56Lftg2niKClmImLTa5DE=";
> +  cargoHash = "sha256-WuPfYxI61wsQyOKqPF7/a3Hx9vMBCkTkoXsZczgeKpg=";
>  
> -  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> -    darwin.apple_sdk.frameworks.CoreFoundation
> -  ];
> +  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.CoreFoundation ];

okay I have no ideas why it fails, I've literally deleted the file locally, recreated it, re-run `nixfmt` on it and the check for formatting is still failing, and the only one that has been successful was the one with `stdenv.isDarwin` instead of `stdenv.hostPlatform.isDarwin` for some reason
