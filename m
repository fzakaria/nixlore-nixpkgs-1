From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libpng
Date: Mon, 01 Jan 2024 23:07:28 +0000
Message-ID: <278130.c1873517507@nixpkgs.nixlore.dev>
In-Reply-To: <278130@nixpkgs.nixlore.dev>
References: <278130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278130#issuecomment-1873517507
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Just pulled `master` again, but it still fails. If you wish to close, please provide instructions to build `libpng`, or for further debugging issue.
> 
> I just used the command you used. Also, the extractor is able to extract .tar.xz archives.
>

Sure, but as far as I understand `nix`, these things are supposed to be reproducible on different machines. So I do hope it's possible to find out what causes the error.

> Can you clear your nix-store? You might have downloaded a broken archive and it's not being recognized.

```
$ nix-store --delete /nix/store/jpqz1p52xw3jlhc8w143v92k0iaar2i4-libpng-1.6.40.tar.xz
1 store paths deleted, 0.97 MiB freed
$ nix-build --option substitute false -A libpng
these 2 derivations will be built:
  /nix/store/h3i4z4dym34jscn0jcixba478v2w00wx-libpng-1.6.40.tar.xz.drv
  /nix/store/hziy2dc91s6jqn00zsv1dqzcgwr8qs3j-libpng-apng-1.6.40.drv
building '/nix/store/h3i4z4dym34jscn0jcixba478v2w00wx-libpng-1.6.40.tar.xz.drv'...

trying https://downloads.sourceforge.net/libpng/libpng-1.6.40.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   382  100   382    0     0    598      0 --:--:-- --:--:-- --:--:--   598
100   363  100   363    0     0    137      0  0:00:02  0:00:02 --:--:--   364
100  997k  100  997k    0     0   367k      0  0:00:02  0:00:02 --:--:--  367k
building '/nix/store/hziy2dc91s6jqn00zsv1dqzcgwr8qs3j-libpng-apng-1.6.40.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/jpqz1p52xw3jlhc8w143v92k0iaar2i4-libpng-1.6.40.tar.xz
do not know how to unpack source archive /nix/store/jpqz1p52xw3jlhc8w143v92k0iaar2i4-libpng-1.6.40.tar.xz
error: builder for '/nix/store/hziy2dc91s6jqn00zsv1dqzcgwr8qs3j-libpng-apng-1.6.40.drv' failed with exit code 1
```

Doesn't seem to change anything.
