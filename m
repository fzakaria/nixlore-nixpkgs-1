From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scummvm: fix building with Freetype 2.13.3
Date: Fri, 25 Oct 2024 18:20:25 +0000
Message-ID: <351240.rc1817173519@nixpkgs.nixlore.dev>
In-Reply-To: <351240.rc1817147480@nixpkgs.nixlore.dev>
References: <351240@nixpkgs.nixlore.dev> <351240.rc1817147480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351240#discussion_r1817173519
X-GitHub-Login: jackwilsdon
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

I think `fetchpatch` is actually normalizing the patch to omit the commit hashes in this case:
```text
$ nix-build -E '(import <nixpkgs> {}).fetchpatch { url = "https://github.com/scummvm/scummvm/commit/65977961b20ba97b1213b5267da0cb1efb49063b.patch"; hash = "sha256-e5dJd3gP8OAD3hEJlvOhMemsNErCKTn7avlprApFig0="; }'
/nix/store/kgvdq0j6295rqm6c9wdd6cspbqdjhjnn-65977961b20ba97b1213b5267da0cb1efb49063b.patch
$ head -n5 /nix/store/kgvdq0j6295rqm6c9wdd6cspbqdjhjnn-65977961b20ba97b1213b5267da0cb1efb49063b.patch
--- a/engines/ags/lib/freetype-2.1.3/autohint/ahglyph.cpp
+++ b/engines/ags/lib/freetype-2.1.3/autohint/ahglyph.cpp
@@ -296,7 +296,11 @@
        AH_Point point = outline->points;
        AH_Point point_limit = point + outline->num_points;
```
