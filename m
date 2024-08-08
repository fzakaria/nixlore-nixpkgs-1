From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixpkgs-manual: Document `runCommandWith`, refactor `runCommand{,CC,Local}`
Date: Thu, 08 Aug 2024 21:24:21 +0000
Message-ID: <333262.rc1710316954@nixpkgs.nixlore.dev>
In-Reply-To: <333262.patch.9e5d56e8c64e@nixpkgs.nixlore.dev>
References: <333262@nixpkgs.nixlore.dev> <333262.patch.9e5d56e8c64e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333262#discussion_r1710316954
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -3,19 +3,36 @@
> [...]
> +as the first argument, and allows specifying `stdenv` freely.
>  
>  `name :: String`
> -:   The name that Nix will append to the store path in the same way that `stdenv.mkDerivation` uses its `name` attribute.
> +:   The derivation's name, which Nix will append to the store path; see [`mkDerivation`](#sec-using-stdenv).
> +
> +`runLocal :: Bool`
> +:   Whether to forces the derivation to be built locally, forgoing the use of substitutors and distributed builds.

I find this sentence a little hard to grasp.
```suggestion
:   If set to `true` this forces the derivation to be built locally. Remote substitutes and distributed builds, won't be used.
```
