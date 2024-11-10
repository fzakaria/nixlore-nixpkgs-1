From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua-language-server: move to by-name; clean derivation
Date: Sun, 10 Nov 2024 21:12:05 +0000
Message-ID: <355032.rc1835783438@nixpkgs.nixlore.dev>
In-Reply-To: <355032.patch.da2a5d47fd00@nixpkgs.nixlore.dev>
References: <355032@nixpkgs.nixlore.dev> <355032.patch.da2a5d47fd00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355032#discussion_r1835783438
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lua-language-server/package.nix b/pkgs/by-name/lu/lua-language-server/package.nix
> @@ -28,20 +27,21 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> -    CoreFoundation
> -    Foundation
> -    ditto
> +    # aligned_alloc
> +    (darwinMinVersionHook "10.15").ditto

```suggestion
    # aligned_alloc
    apple-sdk_11
    (darwinMinVersionHook "10.15")
    rsync
```
