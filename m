From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Wed, 24 Jul 2024 14:22:19 +0000
Message-ID: <318226.rc1689916170@nixpkgs.nixlore.dev>
In-Reply-To: <318226.patch.8c9c8ade2f88@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.patch.8c9c8ade2f88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1689916170
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
> @@ -1,5 +1,14 @@
>  addCMakeParams() {
> -    addToSearchPath CMAKE_PREFIX_PATH $1
> +    addToSearchPath CMAKE_INCLUDE_PATH "$1/include"

https://cmake.org/cmake/help/latest/variable/CMAKE_INCLUDE_PATH.html#variable:CMAKE_INCLUDE_PATH says "semi-colon separated", so I think we need

```suggestion
    addToSearchPathWithCustomDelimiter CMAKE_INCLUDE_PATH ";" "$1/include"
```

I wonder if it'd make sense to add an alias, something like `addCmakeSearchPath` or `addToSemicolonList`, because this construct will already be repeated in `cmake/setup-hooks.h` and we're also using this in `pkgs/development/cuda-modules/setup-hooks/setup-cuda-hook.sh`
