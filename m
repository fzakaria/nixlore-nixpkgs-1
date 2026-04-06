From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nwjs: process_memory_range.cc(75) read out of range
Date: Mon, 06 Apr 2026 16:10:18 +0000
Message-ID: <387111.c4193387558@nixpkgs.nixlore.dev>
In-Reply-To: <387111@nixpkgs.nixlore.dev>
References: <387111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387111#issuecomment-4193387558
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chromium has the same problem. I observed that Chromium is good outside nix-shell but has this "read out of range" error inside nix-shell. Similarly for nwjs. There must be some env in nix-shell that causes this, and indeed the problematic env var is `TMPDIR`. It seems that the problem is that this path cannot be too long. In nix-shell, it is a path with 78 chars. You can use this script to binary-search a maximum tmp dir path length:

```bash
export TMPDIR="/tmp/$(printf "%${1}s" | tr ' ' e)"
mkdir -p "$TMPDIR"
chromium
```

On my machine the maximum allowed length is 61 (when `$1` is `57`). The reason is that Chromium tries to create a socket at `$(mktemp -d -t org.chromium.Chromium.XXXXXX)/SingletonSocket`. Now if you count it, when `TMPDIR` has 62 bytes, the path is exactly 108 bytes long, which is the [limit](https://stackoverflow.com/q/34829600/10245493) of that of a UNIX socket.
