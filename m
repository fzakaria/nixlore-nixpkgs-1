From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdb cannot access libcc1.so plugin
Date: Mon, 30 Sep 2024 08:33:32 +0000
Message-ID: <342904.c2382457078@nixpkgs.nixlore.dev>
In-Reply-To: <342904@nixpkgs.nixlore.dev>
References: <342904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342904#issuecomment-2382457078
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `disableGdbPlugin = true;` specifically comes directly from `pkgs/stdenv/linux/default.nix`:

```nix
  commonGccOverrides = {
    # Use a deterministically built compiler
    # see https://github.com/NixOS/nixpkgs/issues/108475 for context
    reproducibleBuild = true;
    profiledCompiler = false;

    # It appears that libcc1 (which is not a g++ plugin; it is a gdb plugin) gets linked against
    # the libstdc++ from the compiler that *built* g++, not the libstdc++ which was just built.
    # This causes a reference chain from stdenv to the bootstrapFiles:
    #
    #   stdenv -> gcc-lib -> xgcc-lib -> bootstrapFiles
    #
    disableGdbPlugin = true;
  };
```

We apply this override to the multiple stages (probably all that build `gcc`, not just the early ones).
