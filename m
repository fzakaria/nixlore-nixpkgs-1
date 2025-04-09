From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MPV: does not check for userscripts from `/etc/mpv/scripts/`
Date: Wed, 09 Apr 2025 23:23:40 +0000
Message-ID: <397333.c2791182756@nixpkgs.nixlore.dev>
In-Reply-To: <397333@nixpkgs.nixlore.dev>
References: <397333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397333#issuecomment-2791182756
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> strace mpv, search for encoding-profiles.conf

In that case, I believe my PR works - but it requires some hacky bits due to how the meson setup-hook works.

```
newfstatat(AT_FDCWD, "/home/user/.config/mpv/encoding-profiles.conf", 0x7ffe09e148b0, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/home/user/.mpv/encoding-profiles.conf", 0x7ffe09e148b0, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/etc/mpv/encoding-profiles.conf", 0x7ffe09e148b0, 0) = -1 ENOENT (No such file or directory)
```
