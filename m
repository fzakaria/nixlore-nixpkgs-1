From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less: 668->678
Date: Sun, 25 May 2025 07:46:54 +0000
Message-ID: <409382.r2866754455@nixpkgs.nixlore.dev>
In-Reply-To: <409382@nixpkgs.nixlore.dev>
References: <409382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409382#pullrequestreview-2866754455
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

#### Review per https://github.com/NixOS/nixpkgs/tree/063f43f2dbdef86376cc29ad646c45c46e93234c/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [ ] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

More, tested after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/063f43f2dbdef86376cc29ad646c45c46e93234c):

- [x] `less $filename` works as expected
- [x] `less <$filename` works as expected
- [x] `less -N <$filename` works as expected
- [x] `od /dev/urandom | pv -qL 512 | less +F` (replacement for `tail -f`) works as expected
- [x] `git log`, using new `less` as pager, works as expected (tested with `PAGER=$NEW_LESS/bin/less git log`)
- [x] `journalctl`, using new `less` as pager, works as expected (tested with `SYSTEMD_PAGERSECURE=1 PAGER=$NEW_LESS/bin/less journalctl`)

##### Possible improvements

Due to the high number of package rebuilds, this pull request should target the `staging` branch, instead of the `master` branch.  Before doing so, the branch needs to be rebased; please have a close look at the [instructions in the contributing guidelines](https://github.com/NixOS/nixpkgs/blob/063f43f2dbdef86376cc29ad646c45c46e93234c/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging) for this, as correct rebasing can be a tricky endeavor.

Otherwise, this looks good to me.
