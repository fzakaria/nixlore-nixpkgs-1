From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reshape: fix compilation on Darwin
Date: Wed, 27 Mar 2024 15:35:03 +0000
Message-ID: <299323.rc1541355560@nixpkgs.nixlore.dev>
In-Reply-To: <299323.patch.efbc4f3a01fc@nixpkgs.nixlore.dev>
References: <299323@nixpkgs.nixlore.dev> <299323.patch.efbc4f3a01fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299323#discussion_r1541355560
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/reshape/default.nix b/pkgs/development/tools/reshape/default.nix
> @@ -16,6 +18,9 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-VTJ3FNhVLgxo/VVBhk1yF9UUktLXcbrEkYwoyoWFhXA=";
>  
> +  buildInputs =
> +    lib.optional stdenv.isDarwin [ darwin.apple_sdk.frameworks.SystemConfiguration ];

```suggestion
    lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.SystemConfiguration ];
```
