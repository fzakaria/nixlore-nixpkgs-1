From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Fri, 26 Jul 2024 10:01:19 +0000
Message-ID: <318226.rc1692828567@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1689000052@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1689000052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1692828567
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh

so given the meson error and not passing thru the env i think that means we're back to this:

```
addCMakeParams() {
    addToSearchPath CMAKE_INCLUDE_PATH "$1/include"
    addToSearchPath CMAKE_INCLUDE_PATH "$1"

    addToSearchPath CMAKE_LIBRARY_PATH "$1/lib"
    addToSearchPath CMAKE_LIBRARY_PATH "$1"

    addToSearchPath CMAKE_PREFIX_PATH "$1/lib/cmake"
    addToSearchPath CMAKE_PREFIX_PATH "$1/share/cmake"
    addToSearchPath CMAKE_PREFIX_PATH "$1/lib"
    addToSearchPath CMAKE_PREFIX_PATH "$1/share"
}
```

and if there are executables in share or lib that conflict with PATH, tough.
