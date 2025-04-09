From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv-unwrapped: permit system-level config
Date: Wed, 09 Apr 2025 17:04:20 +0000
Message-ID: <397410.c2790406363@nixpkgs.nixlore.dev>
In-Reply-To: <397410@nixpkgs.nixlore.dev>
References: <397410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397410#issuecomment-2790406363
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I'm not 100% sure if this is correct, so I would appreciate some help in testing this or at least how to test this.~~

Verified with `strace mpv` that it now searches in `/etc/mpv/` for the config.

```
newfstatat(AT_FDCWD, "/home/user/.config/mpv/encoding-profiles.conf", 0x7ffe09e148b0, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/home/user/.mpv/encoding-profiles.conf", 0x7ffe09e148b0, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/etc/mpv/encoding-profiles.conf", 0x7ffe09e148b0, 0) = -1 ENOENT (No such file or directory)
```
