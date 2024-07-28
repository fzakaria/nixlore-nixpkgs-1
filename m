From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Sun, 28 Jul 2024 11:56:27 +0000
Message-ID: <318226.c2254491401@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2254491401
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[edit] tho this method breaks down if `NIX_STORE` is set to `/`


so @SomeoneSerge, you might have suggested or implied and i missed it. so seems like we can use cmake's cross framework to avoid patching cmake. can just set `CMAKE_FIND_ROOT_PATH=${NIX_STORE}` and then `CMAKE_PREFIX_PATH` would contain the pkgs paths sans `/nix/store`. this should solve the out of sandbox problem as when cmake tries to search the the paths in the bare `CMAKE_PREFIX_PATH` eg: `/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0` they will be useless without `/nix/store` prepended to them.

still would need to find a solution to the meson problem -- would need to patch in `CMAKE_FIND_ROOT_PATH=${NIX_STORE}` somewhere and maybe some other things.

but cmake would just require setup-hook.sh modifications like
```bash
addCMakeParams() {
    # just a bogus var name to collect paths
    addToSearchPath NIXPKGS_CMAKE_PREFIX_PATH "$1"
}

cmakeConfigurePhase() {
[...]
    # Remove the $NIX_STORE component from the paths so a valid path requires
    # prepending CMAKE_FIND_ROOT_PATH to it. This allows us to use the
    # CMAKE_FIND_ROOT_PATH_MODE_XXX flags to prohibit cmake from looking up
    # programs in the concatenated paths.
    export CMAKE_PREFIX_PATH="${NIXPKGS_CMAKE_PREFIX_PATH//${NIX_STORE}//}"
    cmakeFlags="-DCMAKE_FIND_ROOT_PATH=${NIX_STORE} $cmakeFlags"
    cmakeFlags="-DCMAKE_FIND_ROOT_PATH_MODE_PROGRAM=NEVER $cmakeFlags"
    cmakeFlags="-DCMAKE_FIND_ROOT_PATH_MODE_LIBRARY=ONLY $cmakeFlags"
    cmakeFlags="-DCMAKE_FIND_ROOT_PATH_MODE_INCLUDE=ONLY $cmakeFlags"
[...]
}
```

i suppose someone else can tackle that if they hate the cmake patch.
