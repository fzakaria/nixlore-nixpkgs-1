From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: conditionalize check flags for now
Date: Mon, 11 Nov 2024 16:42:08 +0000
Message-ID: <355228.rc1836944139@nixpkgs.nixlore.dev>
In-Reply-To: <355228.patch.34f5abab7a2e@nixpkgs.nixlore.dev>
References: <355228@nixpkgs.nixlore.dev> <355228.patch.34f5abab7a2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355228#discussion_r1836944139
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/p1/p11-kit/package.nix b/pkgs/by-name/p1/p11-kit/package.nix
> @@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
>      ]))
>    ];
>  
> -  mesonCheckFlags = [
> +  mesonCheckFlags = lib.optionals (stdenv.buildPlatform.isDarwin && stdenv.buildPlatform.isx86_64) [

I don't think this works as it will still leave `mesonCheckFlags` in the derivation as an empty string.
