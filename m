From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: fix darwin build errors due to missing `IOKit` framework
Date: Sat, 18 May 2024 14:03:53 +0000
Message-ID: <312654.rc1605795011@nixpkgs.nixlore.dev>
In-Reply-To: <312654.rc1605788224@nixpkgs.nixlore.dev>
References: <312654@nixpkgs.nixlore.dev> <312654.rc1605788224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312654#discussion_r1605795011
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rcp/package.nix b/pkgs/by-name/rc/rcp/package.nix
> @@ -30,5 +36,7 @@ rustPlatform.buildRustPackage rec {
>      license = with licenses; [ mit ];
>      mainProgram = "rcp";
>      maintainers = with maintainers; [ wykurz ];
> +    # = note: Undefined symbols for architecture x86_64: "_utimensat"
> +    broken = stdenv.isDarwin && stdenv.isx86_64;

Oh, `rustpython` is broken again? Then `darwin.apple_sdk_11_0.rustPlatform` is probably fundamentally broken, I suppose...
