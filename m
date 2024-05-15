From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: Fix build on FreeBSD native + cross
Date: Wed, 15 May 2024 11:21:33 +0000
Message-ID: <311761.rc1601448240@nixpkgs.nixlore.dev>
In-Reply-To: <311761.rc1601209226@nixpkgs.nixlore.dev>
References: <311761@nixpkgs.nixlore.dev> <311761.rc1601209226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311761#discussion_r1601448240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
> @@ -88,6 +88,10 @@ stdenv.mkDerivation rec {
>      "bash_cv_termcap_lib=libncurses"
>    ] ++ lib.optionals (stdenv.hostPlatform.libc == "musl") [
>      "--disable-nls"
> +  ] ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
> +    "bash_cv_getenv_redef=no"
> +  ] ++ lib.optionals (stdenv.hostPlatform.isFreeBSD && stdenv.buildPlatform != stdenv.hostPlatform) [
> +    "bash_cv_dev_fd=absent"

there is probably some extra step required

https://forums.freebsd.org/threads/needless-requirement-for-running-bash.50214/
