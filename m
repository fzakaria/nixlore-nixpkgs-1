From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 01:56:26 +0000
Message-ID: <365057.rc1927979858@nixpkgs.nixlore.dev>
In-Reply-To: <365057.r2571279521@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.r2571279521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1927979858
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quictls/default.nix b/pkgs/development/libraries/quictls/default.nix
> @@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
>  
>    separateDebugInfo =
>      !stdenv.hostPlatform.isDarwin &&
> -    !(stdenv.hostPlatform.useLLVM or false) &&
> +    !stdenv.cc.isClang &&
>      stdenv.cc.isGNU;

I assume this was copied from `openssl` but I really doubt the same considerations apply… I bet this could just be `true`.
