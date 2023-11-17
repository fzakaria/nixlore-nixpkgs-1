From: "6t8k" <6t8k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] audacity: 3.4.1 -> 3.4.2
Date: Fri, 17 Nov 2023 01:07:50 +0000
Message-ID: <267963.c1815575635@nixpkgs.nixlore.dev>
In-Reply-To: <267963@nixpkgs.nixlore.dev>
References: <267963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267963#issuecomment-1815575635
X-GitHub-Login: 6t8k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and runs fine on `x86_64-linux`.

Maybe `ffmpeg_4` could be updated to `ffmpeg_5` or `ffmpeg_6`? According to the release notes, 5 is supported [since 3.2](https://support.audacityteam.org/additional-resources/changelog/older-versions/audacity-3.2#system-changes) and 6 [since 3.3](https://support.audacityteam.org/additional-resources/changelog/older-versions/audacity-3.3#libraries).

The binary seems to be wrapped more times than necessary:
```
((7c2dc527ec9b...))$ l result-audacity/bin/
total 20M
dr-xr-xr-x 2 root root 4.0K Jan  1  1970 .
dr-xr-xr-x 5 root root 4.0K Jan  1  1970 ..
-r-xr-xr-x 2 root root  16K Jan  1  1970 audacity
-r-xr-xr-x 2 root root  16K Jan  1  1970 .audacity-wrapped
-r-xr-xr-x 2 root root  16K Jan  1  1970 .audacity-wrapped_
-r-xr-xr-x 2 root root  20M Jan  1  1970 ..audacity-wrapped-wrapped
```
