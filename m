From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Wed, 24 Jul 2024 14:36:52 +0000
Message-ID: <318226.rc1689940262@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1688988710@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1688988710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1689940262
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
> @@ -1,5 +1,14 @@
>  addCMakeParams() {
> -    addToSearchPath CMAKE_PREFIX_PATH $1
> +    addToSearchPath CMAKE_INCLUDE_PATH "$1/include"
> +    addToSearchPath CMAKE_INCLUDE_PATH "$1"

I think the way `PATH_SUFFIXES` work is they are checked in addition to the prefix, but maybe I'm wrong
