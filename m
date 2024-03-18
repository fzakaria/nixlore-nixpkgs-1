From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-git-sh: 2022-09-30 -> 2024-03-17
Date: Mon, 18 Mar 2024 14:08:09 +0000
Message-ID: <296255.c2004020735@nixpkgs.nixlore.dev>
In-Reply-To: <296255@nixpkgs.nixlore.dev>
References: <296255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296255#issuecomment-2004020735
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I accidentally rebased two commits prior to my initial branch commit. I didn't thought this might cause any issues (and still am confused, because this conflicts with my understanding of git), but here we are :|

Somehow you ended up with those two commits being co-authored by you, hence git thinks they're different commits to the ones that are on master. I think you could fix it with something like this (untested):

```
git reset --soft HEAD~3
git restore --staged maintainers/maintainer-list.nix pkgs/development/python-modules/magika/default.nix pkgs/top-level/all-packages.nix pkgs/top-level/python-packages.nix
git restore maintainers/maintainer-list.nix pkgs/development/python-modules/magika/default.nix pkgs/top-level/all-packages.nix pkgs/top-level/python-packages.nix
rm -rf pkgs/development/python-modules/magika/
```

Then commit your changes and force push again.

Optionally you can rebase again, but I don't think it really matters for this PR, since you're just changing a single file, that hasn't been changed by any other recent commits.

If you're not comfortable with that, feel free to start again with a fresh PR.

Upstream merged another bug fix yesterday, so please also update to the latest (2024-03-17)
