From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phash: compilation fixes
Date: Fri, 08 Nov 2024 12:54:44 +0000
Message-ID: <354135.rc1834361948@nixpkgs.nixlore.dev>
In-Reply-To: <354135.rc1833956403@nixpkgs.nixlore.dev>
References: <354135@nixpkgs.nixlore.dev> <354135.rc1833956403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354135#discussion_r1834361948
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/phash/default.nix b/pkgs/development/libraries/phash/default.nix
> @@ -24,6 +24,15 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-frISiZ89ei7XfI5F2nJJehfQZsk0Mlb4n91q/AiZ2vA=";
>    };
>  
> +  NIX_LDFLAGS = "-lfftw3_threads";
> +
> +  patches = [
> +    (fetchpatch {

1. done
1. could you please elaborate on that one? Both approaches, adding the patch in the repo and referring to it via the URl, would be referring to the same patch even if I was required to force push upstream. Other than GitHub potentially GC'ing the corresponding patch eventually if I were to force push and then let the repo just sit there for years I don't see anything that'd be problematic and even in that case the nixpkgs infrastructure (binary cache and hydra) would keep the patch around, being able to reference it based on the provided hash alone, which means worst case someone would still be able to grab that patch file years later and shove it into nixpkgs anyway. Maybe referencing to the commit specifically in my fork of the repo would be better though since then the link to the commit (i.e. when removing the *.patch* suffix) shows what PR the commit belongs to (kind of odd that GitHub doesn't show that when referencing the commit in the base repo despite there being a PR). I've just assumed referencing patches externally would be preferred similarly to how *Cargo.lock* files in nixpkgs are an issue bloating its size significantly when diffs are taken into account (which is less of a problem here but just comparing the ~100 bytes for URl and hash with the full 1.5kB patch is still an order of magnitude).
