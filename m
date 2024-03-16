From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.diffimg: fix test
Date: Sat, 16 Mar 2024 08:36:59 +0000
Message-ID: <296323.rc1527135264@nixpkgs.nixlore.dev>
In-Reply-To: <296323.rc1527056230@nixpkgs.nixlore.dev>
References: <296323@nixpkgs.nixlore.dev> <296323.rc1527056230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296323#discussion_r1527135264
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

i don't really care if it applies or not, i care whether the build succeeds
if it doesn't apply and the build succeeds regardless, in this case, it's better than the build failing
ofc, that does leave a line to be cleaned up, but i do occasionally read the output of the build process

i think this case is a fair example of wanting a warning instead of a failure
it is a very quick build, and if the test being fixed fails to be fixed, it itself will fail promptly after that
if the test's fix doesn't apply and the build still succeeds, that's an accidental success
which i consider better than an accidental failure

yes, both cases are accidents that need to be fixed, but one doesn't block the things that depend on it :)
