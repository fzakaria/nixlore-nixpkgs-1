From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hareThirdParty.hare-ev: init at unstable-2023-10-31
Date: Sun, 17 Dec 2023 22:12:28 +0000
Message-ID: <274505.c1859300525@nixpkgs.nixlore.dev>
In-Reply-To: <274505@nixpkgs.nixlore.dev>
References: <274505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274505#issuecomment-1859300525
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     1. The date on `version` seems to be wrong:
>        ```
>        [user@hostname:~/hare-ev]$ git log --format=reference 9bdbd02401334b7d762131a46e64ca2cd24846dc | head -n1
>        9bdbd02 (loop::dispatch: fix write while read, 2023-10-05) # <- The date
>        ```
this is an artifact of the commit being merged via fast-forward, and so the date in the log is the date of the commit instead of the date of the merge. all we know is that it was merged after 2023-10-21, and was still the most recent commit through at least 2023-10-31 (i forgot October has 31 days: i guess i was off-by-one)
```
$ git log
commit 3503b2d7c6718bb0d7185032722e50dd650cb65f
Author: Sertonix <sertonix@posteo.net>
Date:   2023-11-01 14:00:53 +0000

    cmd::hget: remove full module name usage

commit 9bdbd02401334b7d762131a46e64ca2cd24846dc
Author: Sertonix <sertonix@posteo.net>
Date:   2023-10-05 10:09:05 +0000

    loop::dispatch: fix write while read

commit 2332b2e37c1490be161ad7bbe69688621dc11b47
Author: Alexey Yerin <yyp@disroot.org>
Date:   2023-10-21 19:25:26 +0300

    Add support for UNIX domain sockets

commit 9c31e89630080df375363482fe9e9938b66b43f5
Author: Drew DeVault <sir@cmpwn.com>
Date:   2023-10-20 09:16:30 +0200

    add ev::do
```
>     2. `hare` may be used to get the `meta` attributes `platforms` and `badPlatforms`, removing the need of having `harec` as a pattern. This should be preferred, since, usually, `Hare` libraries have tests that already depend on `hare`.

fixed
