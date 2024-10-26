From: "GnRlLeclerc" <GnRlLeclerc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python312Packages.triton` build failure on x86_64-linux as of `13bb3040`
Date: Sat, 26 Oct 2024 09:57:55 +0000
Message-ID: <350117.c2439462800@nixpkgs.nixlore.dev>
In-Reply-To: <350117@nixpkgs.nixlore.dev>
References: <350117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350117#issuecomment-2439462800
X-GitHub-Login: GnRlLeclerc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue with nixpkgs at revision 2768c7d042a37de65bb1b5b3268fc987e534c49d.

I tried inspecting the `torch-bin` derivation works, but I do not understand how `triton` is resolved in it:
Building python triton succeeds (version 3.1.0):
```
nix build nixpkgs#python312Packages.triton
# Produces /nix/store/m68xm8gyf282m79hf1phl6z4n6bz4xgd-python3.12-triton-3.1.0
```

However building `torch-bin` fails with the same error as above:
```
NIXPKGS_ALLOW_UNFREE=1 nix build nixpkgs#python312Packages.torch-bin --impure
# The error comes from derivation /nix/store/p49mxpdb58j2vzjr9f4kk1jhjv8h7yxm-python3.12-triton-3.1.0.drv
```

I am a nixpkgs beginner, I don't really know how `torch-bin` alters the `triton` build config, here are pastebins of `nix derivation show` for these 2 derivations which seem to show some differences when diffing the 2:
Working [`/nix/store/m68xm8gyf282m79hf1phl6z4n6bz4xgd-python3.12-triton-3.1.0`](https://pastebin.com/2cWVvEJP)
Broken [`/nix/store/p49mxpdb58j2vzjr9f4kk1jhjv8h7yxm-python3.12-triton-3.1.0`](https://pastebin.com/b5Nr40GB)
