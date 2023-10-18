From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krita: 5.1.5 -> 5.2.0
Date: Wed, 18 Oct 2023 12:40:14 +0000
Message-ID: <261138.rc1363814074@nixpkgs.nixlore.dev>
In-Reply-To: <261138.patch.7a40fdc288e6@nixpkgs.nixlore.dev>
References: <261138@nixpkgs.nixlore.dev> <261138.patch.7a40fdc288e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261138#discussion_r1363814074
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fftw/default.nix b/pkgs/development/libraries/fftw/default.nix
> @@ -25,6 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
>      sha256 = "sha256-VskyVJhSzdz6/as4ILAgDHdCZ1vpIXnlnmIVs0DiZGc=";
>    };
>  
> +  patches = [
> +    ./remove_missing_FFTW3LibraryDepends.patch

There should likely be comments in here documenting:
1. Where the patch comes from (backported from upstream? custom?)
2. Why we need it

Depending on (2), this should possibly also be sent upstream. We usually much prefer backports of upstream accepted patches to custom patches that need to be maintained in nixpkgs long term.
