From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quirc: 2021-10-08 -> 1.2
Date: Sat, 09 Mar 2024 23:14:08 +0000
Message-ID: <294589.rc1518682472@nixpkgs.nixlore.dev>
In-Reply-To: <294589.patch.6b0feb7fcdb8@nixpkgs.nixlore.dev>
References: <294589@nixpkgs.nixlore.dev> <294589.patch.6b0feb7fcdb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294589#discussion_r1518682472
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/quirc/default.nix b/pkgs/tools/graphics/quirc/default.nix
> @@ -1,17 +1,24 @@
>  { lib, stdenv, fetchFromGitHub, SDL_gfx, SDL, libjpeg, libpng, opencv
>  , pkg-config }:
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {

Should this use `stdenv.mkDerivation (finalAttrs: {`?
