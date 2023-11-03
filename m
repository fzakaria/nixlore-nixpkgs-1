From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rsync segfaults with `*** buffer overflow detected ***: terminated `
Date: Fri, 03 Nov 2023 12:35:21 +0000
Message-ID: <265014.c1792361119@nixpkgs.nixlore.dev>
In-Reply-To: <265014@nixpkgs.nixlore.dev>
References: <265014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265014#issuecomment-1792361119
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[illustris@illustris-thinkpad:~/src/nixpkgs/.worktree/master]$ git checkout e86152986c6e6c563ced037c91403318d5a8b447
Previous HEAD position was dcdd9518fe59 Merge pull request #256887 from LeSuisse/glibc-2.37-39
HEAD is now at e86152986c6e glibc: 2.37-39 -> 2.38-0
[illustris@illustris-thinkpad:~/src/nixpkgs/.worktree/master]$ ./check.sh
+ set -e
+ NIXPKGS=/home/illustris/src/nixpkgs/.worktree/master
+ cd /dev/shm/test
+ nix run /home/illustris/src/nixpkgs/.worktree/master#rsync -- --verbose -e 'ssh -l root -T' -FD --checksum --times --perms --recursive --links --delete-excluded --mkpath . .
sending incremental file list
*** buffer overflow detected ***: terminated
rsync: connection unexpectedly closed (0 bytes received so far) [Receiver]
rsync error: error in rsync protocol data stream (code 12) at io.c(231) [Receiver=3.2.7]
./check.sh: line 18: 1977400 Aborted                 (core dumped) nix run $NIXPKGS#rsync -- --verbose -e ssh\ -l\ root\ -T -FD --checksum --times --perms --recursive --links --delete-excluded --mkpath . .
+ false
[illustris@illustris-thinkpad:~/src/nixpkgs/.worktree/master]$ git checkout e86152986c6e6c563ced037c91403318d5a8b447~1
Previous HEAD position was e86152986c6e glibc: 2.37-39 -> 2.38-0
HEAD is now at dcdd9518fe59 Merge pull request #256887 from LeSuisse/glibc-2.37-39
[illustris@illustris-thinkpad:~/src/nixpkgs/.worktree/master]$ ./check.sh
+ set -e
+ NIXPKGS=/home/illustris/src/nixpkgs/.worktree/master
+ cd /dev/shm/test
+ nix run /home/illustris/src/nixpkgs/.worktree/master#rsync -- --verbose -e 'ssh -l root -T' -FD --checksum --times --perms --recursive --links --delete-excluded --mkpath . .
sending incremental file list

sent 38 bytes  received 12 bytes  100.00 bytes/sec
total size is 0  speedup is 0.00
```

https://github.com/NixOS/nixpkgs/commit/e86152986c6e6c563ced037c91403318d5a8b447

This is the change that broke it. Disabling hardening as suggested by @splack works.
