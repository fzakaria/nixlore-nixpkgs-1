From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 15 Dec 2023 23:25:14 +0000
Message-ID: <272380.c1858603455@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-1858603455
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to run `fastddsgen.updateDeps`. On a NixOS system, I get:

    error: creating directory '/tmp/nix-shell-1-0': Read-only file system

Full log [here](https://gist.github.com/wentasah/fa72d19371e012a0c5f6a419ca0f449e).

When I do the same on non-NixOS distro, the error is different:

```
...
[I][2023-12-16T00:19:23+0100] Executing '/nix/store/x0xwspxbsysw7vkf2947yl4bzf7hlhr7-gradle-commands.sh' for '[STANDALONE MODE]'
/usr/bin/env: 'nix-shell': No such file or directory
[I][2023-12-16T00:19:23+0100] pid=2584153 ([STANDALONE MODE]) exited with status: 127, (PIDs left: 0)
```

Of course, `nix-shell` is in my $PATH:
```
$ which nix-shell                                                   
/nix/var/nix/profiles/default/bin/nix-shell
```
As far as I understand,  this nix-shell is called from `nsjail`, where the environment might be different.
