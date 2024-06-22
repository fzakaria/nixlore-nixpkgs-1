From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.amaranth-boards: fix fetchFromGitHub hash stability
Date: Sat, 22 Jun 2024 17:37:55 +0000
Message-ID: <321796.rc1649752304@nixpkgs.nixlore.dev>
In-Reply-To: <321796.rc1649750006@nixpkgs.nixlore.dev>
References: <321796@nixpkgs.nixlore.dev> <321796.rc1649750006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321796#discussion_r1649752304
X-GitHub-Login: tpwrules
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

Did not realize this was known to nixpkgs, thanks for linking. Yeah it's a really unfortunate mis-feature.
