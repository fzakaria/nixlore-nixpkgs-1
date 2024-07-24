From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Wed, 24 Jul 2024 16:57:12 +0000
Message-ID: <318226.rc1690148809@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1689916170@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1689916170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1690148809
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
> @@ -1,5 +1,14 @@
>  addCMakeParams() {
> -    addToSearchPath CMAKE_PREFIX_PATH $1
> +    addToSearchPath CMAKE_INCLUDE_PATH "$1/include"

> https://cmake.org/cmake/help/latest/variable/CMAKE_INCLUDE_PATH.html#variable:CMAKE_INCLUDE_PATH says "semi-colon separated", so I think we need
...

you're looking at the wrong page. that is not the environment variable but the cmake variable. https://cmake.org/cmake/help/latest/envvar/CMAKE_INCLUDE_PATH.html#envvar:CMAKE_INCLUDE_PATH

it is not semi-colon separated but normal unix colon separated -- unless on windows.
