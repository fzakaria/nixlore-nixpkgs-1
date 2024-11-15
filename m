From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyme: 1.8.4 -> 2.1.0
Date: Fri, 15 Nov 2024 13:26:22 +0000
Message-ID: <356166.rc1843767707@nixpkgs.nixlore.dev>
In-Reply-To: <356166.patch.2b9ec91c0d99@nixpkgs.nixlore.dev>
References: <356166@nixpkgs.nixlore.dev> <356166.patch.2b9ec91c0d99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356166#discussion_r1843767707
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyme/package.nix b/pkgs/by-name/cy/cyme/package.nix
> @@ -13,16 +13,21 @@
> [...]
> +    hash = "sha256-1UjzTf0lX4WKNrNR2n/Xb0sfFvF/OnGbHtx6FP3SlM0=";
>    };
>  
> -  cargoHash = "sha256-EW4M072qWCghg4UlhjMBR6DVzKsu/foE+j4MOSiHqNk=";
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "nusb-0.1.10" = "sha256-fo4Bi82/4tlYCeunpFrLVV3J2FtF+P95mF8JwTzVVbA=";

Hmm... they looks waiting the officially releasing 2.x (GitHub releases and homebrew are bumped)

https://github.com/tuna-f1sh/cyme/issues/40

So after releasing https://github.com/kevinmehall/nusb/pull/85 and applied in cyme, this `cargoLock` is needless.
