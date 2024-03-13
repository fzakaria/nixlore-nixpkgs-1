From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {edencommon,fb303,fbthrift,fizz,folly,mvfst,wangle,watchman}: 2024.01.22.00 -> 2024.03.11.00
Date: Wed, 13 Mar 2024 23:35:25 +0000
Message-ID: <295662.rc1524031487@nixpkgs.nixlore.dev>
In-Reply-To: <295662.patch.5ba9ce0e3606@nixpkgs.nixlore.dev>
References: <295662@nixpkgs.nixlore.dev> <295662.patch.5ba9ce0e3606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295662#discussion_r1524031487
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fbthrift/default.nix b/pkgs/development/libraries/fbthrift/default.nix
> @@ -38,7 +38,9 @@ stdenv.mkDerivation rec {
>      flex
>    ];
>  
> -  cmakeFlags = lib.optionals stdenv.isDarwin [
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=ON"

Weirdly, on darwin this needs to be set to `OFF` to avoid running into an issue very similar to https://github.com/facebook/fbthrift/issues/280 (yes, 5 year old issue).

Turns out the `fbthrift` package has _always_  just been building static on macos and building the shared version is broken. The only thing that changed is that in this release it wants `BUILD_SHARED_LIBS` set explicitly (because of https://github.com/facebook/fbthrift/commit/8a08254ef1a27741b39939e5f7aa8b9acb7d791f ?)
