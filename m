From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.diffimg: fix test
Date: Sat, 16 Mar 2024 06:33:13 +0000
Message-ID: <296323.rc1527115681@nixpkgs.nixlore.dev>
In-Reply-To: <296323.rc1527056230@nixpkgs.nixlore.dev>
References: <296323@nixpkgs.nixlore.dev> <296323.rc1527056230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296323#discussion_r1527115681
X-GitHub-Login: kirillrdy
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

tldr we want to know if something we asked for didn't happen


if `replace`  was done to fix a build, then if it fails in the future (eg can no longer apply), then CI would fail.

but if `replace` was there to fix something that build/tests didn't cover then we would never know of a regression.

if we tried to replace something and it didn't happen, surely we would like to know ? I am happy to hear examples where it makes sense to ignore failure (to apply a replace )
