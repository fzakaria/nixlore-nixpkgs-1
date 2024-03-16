From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.diffimg: fix test
Date: Sat, 16 Mar 2024 15:32:00 +0000
Message-ID: <296323.rc1527189903@nixpkgs.nixlore.dev>
In-Reply-To: <296323.patch.a6d212c099b2@nixpkgs.nixlore.dev>
References: <296323@nixpkgs.nixlore.dev> <296323.patch.a6d212c099b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296323#discussion_r1527189903
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diffimg/default.nix b/pkgs/development/python-modules/diffimg/default.nix
> @@ -21,7 +22,10 @@ buildPythonPackage rec {
>    # fix offered to upstream https://github.com/nicolashahn/diffimg/pull/6
>    postPatch = ''
>      substituteInPlace diffimg/test.py \
> -      --replace "from diff import diff" "from diffimg.diff import diff"
> +      --replace-warn "from diff import diff" "from diffimg.diff import diff"
> +  '' + lib.optionalString (pythonAtLeast "3.12") ''
> +    substituteInPlace diffimg/test.py \
> +      --replace-warn "3503192421617232" "3503192421617233"

I'd like to see upstream at least being notified of this problem (even though upstream don't seem particularly responsive) to check others are seeing the same problem.
