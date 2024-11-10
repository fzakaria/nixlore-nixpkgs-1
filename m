From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua-language-server: move to by-name; clean derivation
Date: Sun, 10 Nov 2024 20:30:58 +0000
Message-ID: <355032.rc1835775937@nixpkgs.nixlore.dev>
In-Reply-To: <355032.patch.da2a5d47fd00@nixpkgs.nixlore.dev>
References: <355032@nixpkgs.nixlore.dev> <355032.patch.da2a5d47fd00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355032#discussion_r1835775937
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lua-language-server/package.nix b/pkgs/by-name/lu/lua-language-server/package.nix
> @@ -28,20 +27,20 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> -    CoreFoundation
> -    Foundation
> -    ditto
> +    darwin.ditto

```suggestion
    # aligned_alloc
    apple-sdk_11
    (darwinMinVersionHook "10.15")
```
