From: "ojensen5115" <ojensen5115@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications are slow in Plasma
Date: Thu, 06 Aug 2026 22:16:45 +0000
Message-ID: <363068.c5209501045@nixpkgs.nixlore.dev>
In-Reply-To: <363068@nixpkgs.nixlore.dev>
References: <363068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363068#issuecomment-5209501045
X-GitHub-Login: ojensen5115
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit more detail:

I was looking into this by `strace`ing for `statx` in the plasmashell and pressing the [meta] key to open the kde menu, then ctrl-c'ing strace.

Previously:

```
❯ sudo strace -f -e trace=statx -c -p (pidof plasmashell)
strace: Process 12003 attached with 40 threads
^C
[snip]
% time     seconds  usecs/call     calls    errors syscall
------ ----------- ----------- --------- --------- ----------------
100.00    0.929159           3    250527    250446 statx
------ ----------- ----------- --------- --------- ----------------
100.00    0.929159           3    250527    250446 total

~ took 9s 
❯ 
```

Looking at the actual calls to statx, it's just endless line after line of
```
[pid 15967] statx(AT_FDCWD, "/nix/store/kg779kxb6nf6zvw87gl264vm5ps5h0gg-kstatusnotifieritem-6.28.0/share/plasma/desktoptheme/default/translucent/colors", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_ALL, 0x7ffdc3ff0d40) = -1 ENOENT (No such file or directory)
[pid 15967] statx(AT_FDCWD, "/nix/store/d6dnv6avfrh6h6f9iimzqyxlg23q10ra-kscreenlocker-6.7.3/share/plasma/desktoptheme/default/translucent/colors", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_ALL, 0x7ffdc3ff0d40) = -1 ENOENT (No such file or directory)
[pid 15967] statx(AT_FDCWD, "/nix/store/j93a0qh2c19d1bhviwpi7398vg6k4g0i-libplasma-6.7.3/share/plasma/desktoptheme/default/translucent/colors", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_ALL, 0x7ffdc3ff0d40) = -1 ENOENT (No such file or directory)
```

I noticed the very first one was looking in `/home/ojensen/.local/share/plasma/desktoptheme/default/translucent/colors`. So I just made that file. Then after restarting `plasma-plasmashell`, the same experiment looks like this

```
❯ sudo strace -f -e trace=statx -c -p (pidof plasmashell)
strace: Process 13229 attached with 40 threads
^Cstrace: Process 13334 detached
[snip]
% time     seconds  usecs/call     calls    errors syscall
------ ----------- ----------- --------- --------- ----------------
100.00    0.001078           4       257       163 statx
------ ----------- ----------- --------- --------- ----------------
100.00    0.001078           4       257       163 total

~ took 2s 
❯ 
```
