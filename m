From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: winetricks: not working on WoW64 wine build, detection mechanism fails due to wrapper scripts
Date: Mon, 05 Oct 2026 16:15:55 +0000
Message-ID: <338367.c5998436879@nixpkgs.nixlore.dev>
In-Reply-To: <338367@nixpkgs.nixlore.dev>
References: <338367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338367#issuecomment-5998436879
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `od -An -t x1 -j 0x12 -N 1 "$(command -v wine)"` returns `32` (part of the shebang path),
> confirming `wine` really is a bash wrapper, not an ELF, exactly as described above.

[`file(1)`](https://manned.org/man/file) is a thing:
```sh
$ readlink -f "$(which wine)" | xargs file
/nix/store/c8npmb0vmvmnzk92ik44mw3q7wv03zp4-wine-wow64-11.0/bin/wine: a /nix/store/cbxaqvbsfpqvc78ycrbnjpna5whfcq32-bash-5.3p9/bin/bash -e script, ASCII text executable
```
