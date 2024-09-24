From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] discord: various updates
Date: Tue, 24 Sep 2024 16:06:53 +0000
Message-ID: <344204.c2371725224@nixpkgs.nixlore.dev>
In-Reply-To: <344204@nixpkgs.nixlore.dev>
References: <344204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344204#issuecomment-2371725224
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an updated `discord-update.sh` which makes the `Discord updates` commit and starts a rebase to squash the changes in to it.

```
#!/usr/bin/env bash

git commit --allow-empty -m 'Discord updates'
for d in discord discord-ptb discord-canary discord-development pkgsCross.aarch64-darwin.discord pkgsCross.aarch64-darwin.discord-ptb pkgsCross.aarch64-darwin.discord-canary pkgsCross.aarch64-darwin.discord-development; do
    nix-shell maintainers/scripts/update.nix --argstr commit true --argstr package "$d"
done
git rebase -i HEAD~"$(git log master..HEAD --oneline | wc -l)"
```
