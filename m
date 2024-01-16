From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana-validator: 1.10 -> 1.16
Date: Tue, 16 Jan 2024 17:53:58 +0000
Message-ID: <280118.rc1453775799@nixpkgs.nixlore.dev>
In-Reply-To: <280118.rc1452919712@nixpkgs.nixlore.dev>
References: <280118@nixpkgs.nixlore.dev> <280118.rc1452919712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280118#discussion_r1453775799
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/solana-validator/default.nix b/pkgs/applications/blockchains/solana-validator/default.nix
> @@ -56,8 +60,15 @@ rustPlatform.buildRustPackage rec {
>      inherit hash;
>    };
>  
> -  # partly inspired by https://github.com/obsidiansystems/solana-bridges/blob/develop/default.nix#L29
> -  inherit cargoHash;
> +  patches = [ ./rustc-1.7x.patch ];

```nix
  patches = [
    (fetchpatch {
       url = "https://github.com/solana-labs/solana/commit/9e703f85de4184f577f22a1c72a0d33612f2feb1.patch";
       hash = "sha256-bAKTIQ6FhTk6bIddYULwLfdH5kzNPw1ltXJEfawtAXg=";
       includes = [ "sdk/program/src/account_info.rs" ];
     })
  ];
```
applies cleanly for me.
