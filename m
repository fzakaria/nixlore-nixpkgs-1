From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: envsubst segfaults on startup
Date: Wed, 20 Mar 2024 02:34:01 +0000
Message-ID: <297339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297339
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
envsubst segfaults on startup and cannot be used at all.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-build -A envsubst
2. ./result/bin/envsubst

### Additional context
Bisected on release-23.11:
```
5881a442e79913b648f6ba7cce199c1c21429ffb is the first bad commit
commit 5881a442e79913b648f6ba7cce199c1c21429ffb
Author: Paul Meyer <49727155+katexochen@users.noreply.github.com>
Date:   Wed Mar 6 13:51:18 2024 +0100

    go_1_21: 1.21.6 -> 1.21.8 (PR #293764)
    
    Changelog: https://go.dev/doc/devel/release#go1.21.0
    
    Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
    (cherry picked from commit 5b02c75ac07a1ad525f1d7bfc305a4359d0f2917)

 pkgs/development/compilers/go/1.21.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
```
### Notify maintainers
@nicknovitski

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297339
