From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scummvm: fix building with Freetype 2.13.3
Date: Fri, 25 Oct 2024 18:04:03 +0000
Message-ID: <351240.rc1817147480@nixpkgs.nixlore.dev>
In-Reply-To: <351240.patch.c857d59d7c1b@nixpkgs.nixlore.dev>
References: <351240@nixpkgs.nixlore.dev> <351240.patch.c857d59d7c1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351240#discussion_r1817147480
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/scummvm/default.nix b/pkgs/games/scummvm/default.nix
> @@ -14,6 +14,14 @@ stdenv.mkDerivation rec {
>      hash = "sha256-8/q16MwHhbbmUxiwJOHkjNxrnBB4grMa7qw/n3KLvRc=";
>    };
>  
> +  patches = [
> +    # Fix building with Freetype 2.13.3. Remove after next release.
> +    (fetchpatch {
> +      url = "https://github.com/scummvm/scummvm/commit/65977961b20ba97b1213b5267da0cb1efb49063b.patch";

The repository is big enough that GitHub has expanded the hashes used in the `index …` line to fit. It will likely grow again, leading to reproducibility issues with the patches (as unfortunately neither `fetchpatch` nor the newer `fetchpatch2` handle stripping out this information yet). Could you append `?full_index=1` to the URL and recalculate the hash? Otherwise LGTM, thank you!
