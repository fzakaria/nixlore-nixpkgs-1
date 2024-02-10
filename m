From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] add pkgConfigModules metadata to some dependencies of gtk
Date: Sat, 10 Feb 2024 08:11:47 +0000
Message-ID: <285125.rc1485009958@nixpkgs.nixlore.dev>
In-Reply-To: <285125.patch.c8052997aee2@nixpkgs.nixlore.dev>
References: <285125@nixpkgs.nixlore.dev> <285125.patch.c8052997aee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285125#discussion_r1485009958
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fribidi/default.nix b/pkgs/development/libraries/fribidi/default.nix
> @@ -6,9 +6,10 @@
>  , pkg-config
>  , fixDarwinDylibNames
>  , python3
> +, testers
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: rec {

When using the `mkDerivation (finalAttrs: { })` form, it's important to remove `rec` from the attrset. Otherwise it defeats the purpose of `finalAttrs`, and becomes confusing.

Wherever a derivation attribute is needed, look it up from `finalAttrs`. E.g. `finalAttrs.version`.
