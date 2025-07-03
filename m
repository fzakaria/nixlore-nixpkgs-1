From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sqlite-interactive: fails to find readline
Date: Thu, 03 Jul 2025 20:05:11 +0000
Message-ID: <421157.c3033482153@nixpkgs.nixlore.dev>
In-Reply-To: <421157@nixpkgs.nixlore.dev>
References: <421157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421157#issuecomment-3033482153
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least it links in the needed library for me:
```
$ nix shell github:NixOS/nixpkgs/pull/422190/merge#sqlite-interactive
$ lddtree `which sqlite3` |& unnix
/<<NIX>>/sqlite-interactive-3.50.1-bin/bin/sqlite3 (interpreter => /<<NIX>>/glibc-2.40-66/lib/ld-linux-x86-64.so.2)
    libm.so.6 => /<<NIX>>/glibc-2.40-66/lib/libm.so.6
    libz.so.1 => /<<NIX>>/zlib-1.3.1/lib/libz.so.1
    libreadline.so.8 => /<<NIX>>/readline-8.2p13/lib/libreadline.so.8
    libncursesw.so.6 => /<<NIX>>/ncurses-6.5/lib/libncursesw.so.6
    libc.so.6 => /<<NIX>>/glibc-2.40-66/lib/libc.so.6
```
