From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.lldbPlugins: drop llvm/clang rebuild
Date: Sat, 21 Dec 2024 11:29:15 +0000
Message-ID: <366401.c2558089502@nixpkgs.nixlore.dev>
In-Reply-To: <366401@nixpkgs.nixlore.dev>
References: <366401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366401#issuecomment-2558089502
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Source changes look reasonable. Tried to reproduce, but not seeing the intended effect? I'm on x86_64-linux but passing `--system aarch64-darwin` to `nix-instantiate`.

that shouldn't be an issue -- I can reproduce the same numbers when running on darwin or linux but I can't reproduce the ones you listed. [edit -- need to be using `llvmPackages`  or  `llvmPackages_16` (whatever the default for llvm is)]

```
$ uname -os
Linux GNU/Linux
$ git switch lldbPlugins-no-llvm-rebuild
Switched to branch 'lldbPlugins-no-llvm-rebuild'
Your branch is up to date with 'origin/lldbPlugins-no-llvm-rebuild'.
$ nix-store --query -R $(nix-instantiate -A llvmPackages.lldbPlugins --system aarch64-darwin) | wc -l
1185
$ git checkout HEAD~1
HEAD is now at 087408a40744 couchdb3: 3.4.1 -> 3.4.2 (#361961)
$ nix-store --query -R $(nix-instantiate -A llvmPackages.lldbPlugins --system aarch64-darwin) | wc -l 
1199
```
