From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/linux: apply default compiler errors from GCC 14
Date: Sun, 17 Nov 2024 09:11:24 +0000
Message-ID: <356545.c2481063257@nixpkgs.nixlore.dev>
In-Reply-To: <356545@nixpkgs.nixlore.dev>
References: <356545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356545#issuecomment-2481063257
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two problems:

Firstly, It seems like this breaks the `gcc13` build itself, so we’d have to backport patches for that too, or disable these warnings when compiling GCC. Thankfully it seems like just a couple of declarations in one file, so it probably wouldn’t be too invasive. I’m not sure what’s going on here, really, since we ought to have run into it when trying the GCC 14 bump originally.

Secondly, since I’m not sure if we have a flags file specifically for C, all C++ compilation gives these warnings:

```
cc1plus: warning: '-Werror=' argument '-Werror=implicit-int' is not valid for C++
cc1plus: warning: '-Werror=' argument '-Werror=implicit-function-declaration' is not valid for C++
cc1plus: warning: '-Werror=' argument '-Werror=declaration-missing-parameter-type' is not valid for C++
cc1plus: warning: '-Werror=' argument '-Werror=return-mismatch' is not valid for C++
cc1plus: warning: '-Werror=' argument '-Werror=int-conversion' is not valid for C++
cc1plus: warning: '-Werror=' argument '-Werror=incompatible-pointer-types' is not valid for C++
```

This seems tricky to fix if we don’t want to suppress such warnings in any case where vanilla GCC 13 would be producing them.

@alyssais I’m starting to lean towards just updating to the GCC 14 release branch HEAD instead. It seems like all the known AArch64 issues we ran into were already fixed there weeks ago when we ran into them, and Arch (and IIRC another distro?) are shipping it so it seems like it shouldn’t be too bad to do on unstable. What do you think?
