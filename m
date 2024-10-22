From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lenmus: fix build
Date: Tue, 22 Oct 2024 17:50:12 +0000
Message-ID: <350490.rc1811149901@nixpkgs.nixlore.dev>
In-Reply-To: <350490.rc1810924376@nixpkgs.nixlore.dev>
References: <350490@nixpkgs.nixlore.dev> <350490.rc1810924376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350490#discussion_r1811149901
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lenmus/package.nix b/pkgs/by-name/le/lenmus/package.nix
> @@ -1,37 +1,42 @@
> [...]
> +  openlilylib-fonts,
>  }:
>  
>  let
>    inherit (darwin.apple_sdk.frameworks) Cocoa;
>  in
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

Most packages use "rec". Which is cheap computation wise. The push for a fixed point replacement is a debt to be paid in eval times. If you think this is wise. Go ahead. I won't stop you.
