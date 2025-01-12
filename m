From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igir: 2.11.0 -> 3.0.2, adding support for darwin
Date: Sun, 12 Jan 2025 19:51:42 +0000
Message-ID: <372184.rc1912524722@nixpkgs.nixlore.dev>
In-Reply-To: <372184.rc1912519708@nixpkgs.nixlore.dev>
References: <372184@nixpkgs.nixlore.dev> <372184.rc1912519708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372184#discussion_r1912524722
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igir/package.nix b/pkgs/by-name/ig/igir/package.nix
> @@ -2,46 +2,87 @@
> [...]
> +  igir,
> +  nodejs,
>  }:
> -
>  buildNpmPackage rec {
>    pname = "igir";
> -  version = "2.11.0";
> +  version = "3.0.1";

No matter what's merged, this version bump will only reach the unstable nixpkgs branches, so I think it's expected that things might break. This doesn't mean that we should merge broken programs, but it means that we do our best to make sure that it works and that it's fine if it does break since we can report any issues upstream and fix it not just for us, but for anyone using the package in the future.

> Besides, I wasn't certain about the culture that nix has around those things and felt the patch might be on the safer side.

From my experience, patches that are either small or critical are okay, but the rest are just maintenance burden, especially if there are better solutions.

> If you'd rather want me to pick up ec6c1849fdbe418d9b08270a5c5c577b9de16779 as v3.0.1, that's also fine with me.

I'm okay with using that or the latest commit. If you don't know, the way we name unstable versions is the "last_tag-unstable-commit_date", so that would be: `version = "3.0.1-unstable-2024-09-27";` for the commit you picked (see [the docs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning)).
