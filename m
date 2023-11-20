From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Added games/gnoll dice roller
Date: Mon, 20 Nov 2023 21:58:17 +0000
Message-ID: <266976.c1819870478@nixpkgs.nixlore.dev>
In-Reply-To: <266976@nixpkgs.nixlore.dev>
References: <266976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266976#issuecomment-1819870478
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, 683 commits seem a bit much :-)

Probably the easiest way to fix it is as follows (you can also give me write permissions for your fork and I'll do it), even if it's a bit heavy-handed:

1. You copy the three files you changed to a safe location.
2. `git checkout origin/master`
3. `get pull --ff-only`
4. You add yourself to the maintainers list and run `git commit` with commit message "maintainers: add 0x4d6165"
5. You restore pkgs/games/gnoll/default.nix from the safe location and, manually, add gnoll to pkgs/top-level/all-packages.nix at the correction location, and run `git commit` with message "gnoll: init at 4.3.4"
6. `git checkout -B master`
7. `git push own --force`

This assumes that there are two remotes in .git/config, one named `origin` for NixOS/nixpkgs and one named `own` for your fork. My .git/config looks like this:

```
[core]
        repositoryformatversion = 0
        filemode = true
        bare = false
        logallrefupdates = true
[remote "origin"]
        url = git@github.com:NixOS/nixpkgs.git
        fetch = +refs/heads/master:refs/remotes/origin/master
[branch "master"]
        remote = origin
        merge = refs/heads/master
[remote "own"]
        url = git@github.com:iblech/nixpkgs.git
        fetch = +refs/heads/*:refs/remotes/own/*
```
