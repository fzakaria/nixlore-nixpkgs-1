From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] starship: refactor, move to by-name, etc
Date: Thu, 17 Apr 2025 02:13:40 +0000
Message-ID: <399355.rc2048078347@nixpkgs.nixlore.dev>
In-Reply-To: <399355.rc2048070016@nixpkgs.nixlore.dev>
References: <399355@nixpkgs.nixlore.dev> <399355.rc2048070016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399355#discussion_r2048078347
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starship/package.nix b/pkgs/by-name/st/starship/package.nix
> @@ -28,17 +26,6 @@ rustPlatform.buildRustPackage rec {
>      cmake
>    ];
>  
> -  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [

https://nixos.org/manual/nixpkgs/unstable/#sec-darwin-legacy-frameworks
> You may see references to darwin.apple_sdk.frameworks. This is the legacy SDK pattern, and it is being phased out. All packages in darwin.apple_sdk, darwin.apple_sdk_11_0, and darwin.apple_sdk_12_3 are stubs that do nothing. If your derivation references them, you can delete them. The default SDK should be enough to build your package.
