From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mimalloc.dev: fails to include mimalloc subdirectory
Date: Mon, 30 Sep 2024 12:20:55 +0000
Message-ID: <345498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345498
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

mimalloc.dev: fails to include mimalloc subdirectory containing: atomic.h, internal.h, prim.h, track.h, types.h

### Steps To Reproduce
1. nix build .#mimalloc.dev
2. ls ./result-dev/include/mimalloc/

### Expected behavior

This should happen:

![image](https://github.com/user-attachments/assets/2815445f-e1cf-4b89-ba2e-25ee1b05d9a5)

### Additional context
Force adding the sub-directory as:
> cp -r $src/include/mimalloc $dev/include/mimalloc/

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/mimalloc/default.nix#L47

Question: Shouldn't sub-directories be automatically added?
(I think, it should, which also means this is a side-effect of somewhere else wrong.)

~~My **guess** is sub-directories aren't included here:~~

~~https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/multiple-outputs.sh#L108~~

### Notify maintainers

CC @kamadorueda @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345498
