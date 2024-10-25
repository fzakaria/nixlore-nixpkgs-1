From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scummvm: fix building with Freetype 2.13.3
Date: Fri, 25 Oct 2024 19:09:01 +0000
Message-ID: <351240.rc1817221706@nixpkgs.nixlore.dev>
In-Reply-To: <351240.rc1817147480@nixpkgs.nixlore.dev>
References: <351240@nixpkgs.nixlore.dev> <351240.rc1817147480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351240#discussion_r1817221706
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

Oh, wow, it’s even more cursed than I thought… `fetchpatch` does this correctly, but the new and improved(!) `fetchpatch2` *doesn’t*. Okay, this is fine then, sorry for the confusion!
