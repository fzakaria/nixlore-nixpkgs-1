From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.diffimg: fix test
Date: Sat, 16 Mar 2024 06:26:04 +0000
Message-ID: <296323.rc1527113971@nixpkgs.nixlore.dev>
In-Reply-To: <296323.rc1527056230@nixpkgs.nixlore.dev>
References: <296323@nixpkgs.nixlore.dev> <296323.rc1527056230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296323#discussion_r1527113971
X-GitHub-Login: evils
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

`replace-warn` seems non-blocking, which seems more robust
is there a particular reason you're implying `replace-fail` is better?
