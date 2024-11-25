From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qt5.qtwebengine: fix build with clang
Date: Mon, 25 Nov 2024 09:07:47 +0000
Message-ID: <358759.rc1856186039@nixpkgs.nixlore.dev>
In-Reply-To: <358759.rc1855951684@nixpkgs.nixlore.dev>
References: <358759@nixpkgs.nixlore.dev> <358759.rc1855951684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358759#discussion_r1856186039
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -180,6 +180,17 @@ let
>        ./qtwebengine-darwin-no-platform-check.patch
>        ./qtwebengine-mac-dont-set-dsymutil-path.patch
>        ./qtwebengine-darwin-checks.patch
> +    ] ++ lib.optionals stdenv.cc.isClang [

With all that said, there is one main benefit to conditionals: they can avoid rebuilds so that things can go directly to `master`. In this case that could be beneficial as otherwise 24.11 will have a broken Qt 5 WebEngine for a few weeks after release. But frequently people will add conditionals to avoid rebuilds and then not get around to cleaning them up on `staging`, so it’s easier to just tell people to target `staging` directly and skip the conditionals :)

If you want to do the additional effort, then you could retarget this to `master`, keep the conditional, and then send a PR to `staging` after the periodic merge goes through to drop it. But usually things are not so time‐sensitive that they can’t wait a week or two to make the process simpler and avoid a pile‐up of conditionals.
