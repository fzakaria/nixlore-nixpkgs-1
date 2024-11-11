From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phash: compilation fixes
Date: Mon, 11 Nov 2024 16:05:17 +0000
Message-ID: <354135.rc1836897020@nixpkgs.nixlore.dev>
In-Reply-To: <354135.rc1833956403@nixpkgs.nixlore.dev>
References: <354135@nixpkgs.nixlore.dev> <354135.rc1833956403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354135#discussion_r1836897020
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

Thank you very much, I didn't know that documentation existed.
The patch has been exported using `git format-patch` and added to nixpkgs.
I've also rebased, resolved the merge conflict, and tested whether the patch still works, everything should be fine with the latest push.
