From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: "winegstreamer: failed to create decodebin, are 64-bit GStreamer "base" plugins installed?" Seeing this error with Bottles when running a game
Date: Tue, 14 May 2024 12:49:01 +0000
Message-ID: <311004.c2110145853@nixpkgs.nixlore.dev>
In-Reply-To: <311004@nixpkgs.nixlore.dev>
References: <311004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311004#issuecomment-2110145853
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working:
- [bottles-3f25b9d.log](https://github.com/NixOS/nixpkgs/files/15318664/bottles-3f25b9d.log)
- [bottles-present-libenv.log](https://github.com/NixOS/nixpkgs/files/15318671/bottles-present-libenv.log)
- [bottles-present-usrlibenv.log](https://github.com/NixOS/nixpkgs/files/15318672/bottles-present-usrlibenv.log)

Broken: [bottles-present.log](https://github.com/NixOS/nixpkgs/files/15318693/bottles-present.log)

EDIT: Unredacted the logs (sorry for doing that...).
I should also have said that they don't say much.
Added more logs (see below).

Do note that I'm running a 32 bit game, that's why `bottles-present-libenv.log` (and similarly, `bottles-present-usrlibenv.log`) says:
```
(wine:82478): GStreamer-WARNING **: 10:31:18.727: Failed to load plugin '/lib64/gstreamer-1.0/libgstqsv.so': /lib64/gstreamer-1.0/libgstqsv.so: wrong ELF class: ELFCLASS64
```

EDIT2: Logs obtained with `strace -ff -e trace=stat,openat,readlink bottles 2>&1 | grep -F gst`
- [strace-bad.log](https://github.com/NixOS/nixpkgs/files/15506010/strace-bad.log)
- [strace-good.log](https://github.com/NixOS/nixpkgs/files/15506011/strace-good.log)
