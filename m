From: "whitequark" <whitequark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.amaranth-boards: fix fetchFromGitHub hash stability
Date: Sun, 23 Jun 2024 03:45:14 +0000
Message-ID: <321796.rc1649880260@nixpkgs.nixlore.dev>
In-Reply-To: <321796.rc1649750006@nixpkgs.nixlore.dev>
References: <321796@nixpkgs.nixlore.dev> <321796.rc1649750006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321796#discussion_r1649880260
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amaranth-boards/default.nix b/pkgs/development/python-modules/amaranth-boards/default.nix
> @@ -19,7 +19,9 @@ buildPythonPackage rec {
>      owner = "amaranth-lang";
>      repo = "amaranth-boards";
>      rev = "aba2300dc83216523e1c98fdb22471cb4bac5027";
> -    hash = "sha256-IMhNMkOf6dg4Djyi39TDTpU0S3TQM1+e6TBoyiITaos=";
> +    # these files change depending on git branch status
> +    postFetch = "rm -f $out/.git_archival.txt $out/.gitattributes";

I am fairly confident there is a way to implement `.git_archival.txt` which would not change the tarball iff your versioning strategy (tag assignment) does not result in retroactively changing the version for a normal git checkout (which is also very bad for obvious reasons).

I am also fairly confident that export-subst is too crude of a mechanism to do that, so I do sympathize with both the Nix folks in particular, and with anyone complaining about reproducibility in general. I have just also had unpleasant conversations with people who reasonably expect tarballs to be buildable as-is, so it's being caught between a rock and a hard place.
