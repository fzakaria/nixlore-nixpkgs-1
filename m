From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Wed, 20 Mar 2024 01:18:22 +0000
Message-ID: <293498.rc1531415656@nixpkgs.nixlore.dev>
In-Reply-To: <293498.rc1531279908@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev> <293498.rc1531279908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#discussion_r1531415656
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/bartender/default.nix b/pkgs/os-specific/darwin/bartender/default.nix
> @@ -1,48 +1,31 @@
> [...]
> -, stdenvNoCC
>  , fetchurl
> -, _7zz
> +, darwin
>  }:
>  
> -stdenvNoCC.mkDerivation (finalAttrs: {
> +darwin.installBinaryPackage rec {

Update:

Sorry @stepbrobd for my misunderstanding your point. You're right about the current implementation of `installBinaryPackage` handling only a plain attribute set.

I just want to point out that such support is not impossible or unsuitable outside `stdenv.mkDerivation`. We only need to modify the implementation of `installBinaryPackage` a bit to support it.
