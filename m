From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: clarify guidelines for `meta.mainProgram`
Date: Thu, 18 Jan 2024 13:03:07 +0000
Message-ID: <281490.rc1457410953@nixpkgs.nixlore.dev>
In-Reply-To: <281490.rc1455362047@nixpkgs.nixlore.dev>
References: <281490@nixpkgs.nixlore.dev> <281490.rc1455362047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281490#discussion_r1457410953
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -384,7 +384,7 @@ All versions of a package _must_ be included in `all-packages.nix` to make sure
>  * `meta.license` must be set and match the upstream license.
>    * If there is no upstream license, `meta.license` should default to `lib.licenses.unfree`.
>    * If in doubt, try to contact the upstream developers for clarification.
> -* `meta.mainProgram` must be set when appropriate.
> +* `meta.mainProgram` must be set when there is any main executable for the package in `$bin/bin` or `$out/bin`. Always use a hardcoded string (don't use `pname`, for example).

Out of scope for this PR but if there is no main program `nix run nixpkgs#coreutils` should have a more helpful behavior rather than try to launch pname as a binary. Maybe it should just output `This package provides several executables of similar importance, please use nix shell nixpkgs#coreutils if you want to run one of them`.
