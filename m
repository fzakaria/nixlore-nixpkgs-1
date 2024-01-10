From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.buildFHSEnv.libtinfo: init
Date: Wed, 10 Jan 2024 06:26:13 +0000
Message-ID: <279844.c1884262515@nixpkgs.nixlore.dev>
In-Reply-To: <279844@nixpkgs.nixlore.dev>
References: <279844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279844#issuecomment-1884262515
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW Debian packages `libtinfo` and `libncurses` in two different packages:

https://packages.debian.org/bookworm/amd64/libtinfo6/filelist

https://packages.debian.org/bookworm/amd64/libncurses6/filelist

And we have many symlinks there instead:

```
total 756
lrwxrwxrwx 1 root root     11 Jan  1  1970 libform.so -> libformw.so
lrwxrwxrwx 1 root root     13 Jan  1  1970 libform.so.6 -> libformw.so.6
lrwxrwxrwx 1 root root     13 Jan  1  1970 libformw.so -> libformw.so.6
lrwxrwxrwx 1 root root     15 Jan  1  1970 libformw.so.6 -> libformw.so.6.4
-r-xr-xr-x 1 root root  92064 Jan  1  1970 libformw.so.6.4
lrwxrwxrwx 1 root root     11 Jan  1  1970 libmenu.so -> libmenuw.so
lrwxrwxrwx 1 root root     13 Jan  1  1970 libmenu.so.6 -> libmenuw.so.6
lrwxrwxrwx 1 root root     13 Jan  1  1970 libmenuw.so -> libmenuw.so.6
lrwxrwxrwx 1 root root     15 Jan  1  1970 libmenuw.so.6 -> libmenuw.so.6.4
-r-xr-xr-x 1 root root  50440 Jan  1  1970 libmenuw.so.6.4
lrwxrwxrwx 1 root root     14 Jan  1  1970 libncurses.so -> libncursesw.so
lrwxrwxrwx 1 root root     16 Jan  1  1970 libncurses.so.6 -> libncursesw.so.6
lrwxrwxrwx 1 root root     16 Jan  1  1970 libncursesw.so -> libncursesw.so.6
lrwxrwxrwx 1 root root     18 Jan  1  1970 libncursesw.so.6 -> libncursesw.so.6.4
-r-xr-xr-x 1 root root 517560 Jan  1  1970 libncursesw.so.6.4
lrwxrwxrwx 1 root root     12 Jan  1  1970 libpanel.so -> libpanelw.so
lrwxrwxrwx 1 root root     14 Jan  1  1970 libpanel.so.6 -> libpanelw.so.6
lrwxrwxrwx 1 root root     14 Jan  1  1970 libpanelw.so -> libpanelw.so.6
lrwxrwxrwx 1 root root     16 Jan  1  1970 libpanelw.so.6 -> libpanelw.so.6.4
-r-xr-xr-x 1 root root  25856 Jan  1  1970 libpanelw.so.6.4
lrwxrwxrwx 1 root root     14 Jan  1  1970 libtinfo.so -> libncursesw.so
lrwxrwxrwx 1 root root     16 Jan  1  1970 libtinfo.so.6 -> libncursesw.so.6
lrwxrwxrwx 1 root root     17 Jan  1  1970 terminfo -> ../share/terminfo
```

Could it be that because `libtinfo.so.6` is a symlink `buildFHSEnv` doesn't put it in `/lib/`?
