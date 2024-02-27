From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunwind: 1.8.0 -> 1.8.1
Date: Tue, 27 Feb 2024 00:25:04 +0000
Message-ID: <291682.rc1503476271@nixpkgs.nixlore.dev>
In-Reply-To: <291682.patch.f854ac4b41ba@nixpkgs.nixlore.dev>
References: <291682@nixpkgs.nixlore.dev> <291682.patch.f854ac4b41ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291682#discussion_r1503476271
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libunwind/default.nix b/pkgs/development/libraries/libunwind/default.nix
> @@ -21,9 +21,15 @@ stdenv.mkDerivation rec {
> [...]
> +  configureFlags = [
> +    # Starting from 1.8.1 libunwind installs testsuite by default.
> +    # As we don't run the tests we disable it (this also fixes circular
> +    # reference install failure).
> +    "--disable-tests"
> +    # Without latex2man, no man pages are installed despite being
> +    # prebuilt in the source tarball.
> +    "LATEX2MAN=${buildPackages.coreutils}/bin/true"

Very lame.
