From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.amaranth-boards: fix fetchFromGitHub hash stability
Date: Fri, 28 Jun 2024 16:31:38 +0000
Message-ID: <321796.rc1659001675@nixpkgs.nixlore.dev>
In-Reply-To: <321796.rc1649750006@nixpkgs.nixlore.dev>
References: <321796@nixpkgs.nixlore.dev> <321796.rc1649750006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321796#discussion_r1659001675
X-GitHub-Login: lf-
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

I think it should be perfectly sound to do to future ones and only then swap the substitution spec. Also there's a tags=true option on that descriptor if you want to also consider unannotated tags. and there's a filter you can use to which tags it considers. see PRETTY FORMATS in git-log(1).

I think annotating existing tags is probably safe as well (though i expect someone pulling tags might wind up annoyed because they will change id they point to). I expect it is likely safe for our code as well. 

I've not looked at the code but you may have to adjust the stuff consuming it because it will give you v1.0-50-abcdef0123 instead of just tag names on the current commit; in the case of it being a tag however it will just give you the tag itself.
