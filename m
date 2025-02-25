From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata: fix darwin build
Date: Tue, 25 Feb 2025 05:39:11 +0000
Message-ID: <384944.rc1968973143@nixpkgs.nixlore.dev>
In-Reply-To: <384944.patch.9e23d798aada@nixpkgs.nixlore.dev>
References: <384944@nixpkgs.nixlore.dev> <384944.patch.9e23d798aada@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384944#discussion_r1968973143
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanata/package.nix b/pkgs/by-name/ka/kanata/package.nix
> @@ -25,7 +24,16 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> -  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.IOKit ];
> +  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> +    apple-sdk_13
> +    (darwinMinVersionHook "13.0")
> +  ];
> +
> +  nativeBuildInputs = lib.optional stdenv.hostPlatform.isDarwin [

```suggestion
  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
```
