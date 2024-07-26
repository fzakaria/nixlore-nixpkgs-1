From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Fri, 26 Jul 2024 19:13:16 +0000
Message-ID: <318226.rc1693488351@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1689000052@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1689000052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1693488351
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh

ok. this works:

modify cmake setup-hook.sh
```
addCMakeParams() {
    addToSearchPath CMAKE_FIND_ROOT_PATH $1
}
[...]
    cmakeFlags="-DCMAKE_FIND_ROOT_PATH=${CMAKE_FIND_ROOT_PATH//:/;} $cmakeFlags"
    cmakeFlags="-DCMAKE_FIND_ROOT_PATH_MODE_PROGRAM=NEVER $cmakeFlags"
    cmakeFlags="-DCMAKE_FIND_ROOT_PATH_MODE_LIBRARY=ONLY $cmakeFlags"
    cmakeFlags="-DCMAKE_FIND_ROOT_PATH_MODE_INCLUDE=ONLY $cmakeFlags"
    cmakeFlags="-DCMAKE_PREFIX_PATH=/ $cmakeFlags"
```

```
nix-build -E 'with import ./.{}; castxml.override { stdenv = clangStdenv; cmake = cmake3; }'
```

the downside is needing to set `CMAKE_PREFIX_PATH` to `/` which is not great when trying to do out-of-sandbox builds on non-nixos systems, eg: darwin or when using nix-shell. meson is still broken when using `cmake` to find packages.
