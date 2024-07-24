From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Wed, 24 Jul 2024 01:43:12 +0000
Message-ID: <318226.rc1689002948@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1688988710@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1688988710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1689002948
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
> @@ -1,5 +1,14 @@
>  addCMakeParams() {
> -    addToSearchPath CMAKE_PREFIX_PATH $1
> +    addToSearchPath CMAKE_INCLUDE_PATH "$1/include"
> +    addToSearchPath CMAKE_INCLUDE_PATH "$1"

because this replicates what `CMAKE_PREFIX_PATH` does. it adds `include` to the search path first and then the bare directory last. there is code which relies on this working. looking at the edit in https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2175370938 it seems like plasma5Packages.libksysguard  has some custom module finder that requires the bare directory to find headers because it adds `include` suffix to the search path...

https://github.com/KDE/libksysguard/blob/b1b4989cf630122f3d58868a884e624a620eaf03/cmake/FindNL.cmake#L36-L38
