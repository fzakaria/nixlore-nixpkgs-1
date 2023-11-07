From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zellij: 0.38.2 -> 0.39.0
Date: Tue, 07 Nov 2023 13:06:59 +0000
Message-ID: <266029.rc1384884740@nixpkgs.nixlore.dev>
In-Reply-To: <266029.rc1384795041@nixpkgs.nixlore.dev>
References: <266029@nixpkgs.nixlore.dev> <266029.rc1384795041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266029#discussion_r1384884740
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zellij/default.nix b/pkgs/tools/misc/zellij/default.nix
> @@ -3,6 +3,7 @@
>  , rustPlatform
>  , stdenv
>  , installShellFiles
> +, perl

Oh, perl is a dependency of openssl (they have their own custom, perl-based configure script) and this release of zellij added openssl as a dependency.
Also, for rust stuff, all dependencies are vendored, so openssl is built as part of the zellij build.

Honestly, I didn't notice this from the release diff either, I just built the new version and the error that I got was pretty clear.
