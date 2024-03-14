From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {edencommon,fb303,fbthrift,fizz,folly,mvfst,wangle,watchman}: 2024.01.22.00 -> 2024.03.11.00
Date: Thu, 14 Mar 2024 01:11:51 +0000
Message-ID: <295662.rc1524083889@nixpkgs.nixlore.dev>
In-Reply-To: <295662.rc1524031487@nixpkgs.nixlore.dev>
References: <295662@nixpkgs.nixlore.dev> <295662.rc1524031487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295662#discussion_r1524083889
X-GitHub-Login: sdht0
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

Alright I've made the flag conditional on darwin.
