From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/steam: add option `extraPackages` `fontPackages`, fix CJK fonts on client
Date: Wed, 22 May 2024 16:43:33 +0000
Message-ID: <312268.c2125280037@nixpkgs.nixlore.dev>
In-Reply-To: <312268@nixpkgs.nixlore.dev>
References: <312268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312268#issuecomment-2125280037
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steam do access the true font file

`cat strace.txt |grep sarasa`
```log
[pid 11553] statx(AT_FDCWD, "/nix/store/xw74k7lqbbn993qpsx7xxd7hwhigcg53-sarasa-gothic-1.0.12", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_BASIC_STATS, {stx_mask=STATX_ALL|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFDIR|0555, stx_size=10, ...}) = 0
[pid 11553] openat(AT_FDCWD, "/nix/store/xw74k7lqbbn993qpsx7xxd7hwhigcg53-sarasa-gothic-1.0.12", O_RDONLY|O_LARGEFILE|O_CLOEXEC) = 27
[pid 11553] openat(AT_FDCWD, "/nix/store/xw74k7lqbbn993qpsx7xxd7hwhigcg53-sarasa-gothic-1.0.12/.uuid", O_RDONLY|O_LARGEFILE|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 11553] openat(AT_FDCWD, "/nix/store/xw74k7lqbbn993qpsx7xxd7hwhigcg53-sarasa-gothic-1.0.12/.uuid", O_RDONLY|O_LARGEFILE|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 11553] statx(AT_FDCWD, "/nix/store/xw74k7lqbbn993qpsx7xxd7hwhigcg53-sarasa-gothic-1.0.12/share", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_BASIC_STATS,  <unfinished ...>
[pid 11553] openat(AT_FDCWD, "/nix/store/xw74k7lqbbn993qpsx7xxd7hwhigcg53-sarasa-gothic-1.0.12/share", O_RDONLY|O_LARGEFILE|O_CLOEXEC <unfinished ...>
[pid 11553] openat(AT_FDCWD, "/nix/store/xw74k7lqbbn993qpsx7xxd7hwhigcg53-sarasa-gothic-1.0.12/share/.uuid", O_RDONLY|O_LARGEFILE|O_CLOEXEC <unfinished ...>
[pid 11553] openat(AT_FDCWD, "/nix/store/xw74k7lqbbn993qpsx7xxd7hwhigcg53-sarasa-gothic-1.0.12/share/.uuid", O_RDONLY|O_LARGEFILE|O_CLOEXEC <unfinished ...>
[pid 11553] statx(AT_FDCWD, "/nix/store/xw74k7lqbbn993qpsx7xxd7hwhigcg53-sarasa-gothic-1.0.12/share/fonts", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_BASIC_STATS, {stx_mask=STATX_ALL|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFDIR|0555, stx_size=16, ...}) = 0
[pid 11553] openat(AT_FDCWD, "/nix/store/xw74k7lqbbn993qpsx7xxd7hwhigcg53-sarasa-gothic-1.0.12/share/fonts", O_RDONLY|O_LARGEFILE|O_CLOEXEC <unfinished ...>
[pid 11553] openat(AT_FDCWD, "/nix/store/xw74k7lqbbn993qpsx7xxd7hwhigcg53-sarasa-gothic-1.0.12/share/fonts/.uuid", O_RDONLY|O_LARGEFILE|O_CLOEXEC <unfinished ...>
[pid 11553] openat(AT_FDCWD, "/nix/store/xw74k7lqbbn993qpsx7xxd7hwhigcg53-sarasa-gothic-1.0.12/share/fonts/.uuid", O_RDONLY|O_LARGEFILE|O_CLOEXEC <unfinished ...>
[pid 11553] statx(AT_FDCWD, "/nix/store/xw74k7lqbbn993qpsx7xxd7hwhigcg53-sarasa-gothic-1.0.12/share/fonts/truetype", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_BASIC_STATS, strace: Process 11665 attached
[pid 11553] openat(AT_FDCWD, "/nix/store/xw74k7lqbbn993qpsx7xxd7hwhigcg53-sarasa-gothic-1.0.12/share/fonts/truetype", O_RDONLY|O_LARGEFILE|O_CLOEXEC <unfinished ...>
[pid 11553] openat(AT_FDCWD, "/nix/store/xw74k7lqbbn993qpsx7xxd7hwhigcg53-sarasa-gothic-1.0.12/share/fonts/truetype/.uuid", O_RDONLY|O_LARGEFILE|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 11553] openat(AT_FDCWD, "/nix/store/xw74k7lqbbn993qpsx7xxd7hwhigcg53-sarasa-gothic-1.0.12/share/fonts/truetype/.uuid", O_RDONLY|O_LARGEFILE|O_CLOEXEC <unfinished ...>
[pid 11553] access("/nix/store/xw74k7lqbbn993qpsx7xxd7hwhigcg53-sarasa-gothic-1.0.12/share/fonts/truetype/Sarasa-Regular.ttc", F_OK <unfinished ...>
[pid 11553] openat(AT_FDCWD, "/nix/store/xw74k7lqbbn993qpsx7xxd7hwhigcg53-sarasa-gothic-1.0.12/share/fonts/truetype/Sarasa-Regular.ttc", O_RDONLY|O_LARGEFILE <unfinished ...>
[pid 11553] access("/nix/store/xw74k7lqbbn993qpsx7xxd7hwhigcg53-sarasa-gothic-1.0.12/share/fonts/truetype/Sarasa-Bold.ttc", F_OK <unfinished ...>
[pid 11553] openat(AT_FDCWD, "/nix/store/xw74k7lqbbn993qpsx7xxd7hwhigcg53-sarasa-gothic-1.0.12/share/fonts/truetype/Sarasa-Bold.ttc", O_RDONLY|O_LARGEFILE <unfinished ...>
[pid 11553] access("/nix/store/xw74k7lqbbn993qpsx7xxd7hwhigcg53-sarasa-gothic-1.0.12/share/fonts/truetype/Sarasa-SemiBold.ttc", F_OK <unfinished ...>
[pid 11553] openat(AT_FDCWD, "/nix/store/xw74k7lqbbn993qpsx7xxd7hwhigcg53-sarasa-gothic-1.0.12/share/fonts/truetype/Sarasa-SemiBold.ttc", O_RDONLY|O_LARGEFILE <unfinished ...>
```
Other may related infomation:

> Note: When Steam cannot find the Arial font, font-config likes to fall back onto the Helvetica bitmap font. Steam does not render this and possibly other bitmap fonts correctly, so either removing problematic fonts or [disabling bitmap fonts](https://wiki.archlinux.org/title/Font_configuration#Disable_bitmap_fonts) will most likely fix the issue without installing the Arial or ArialBold fonts. The font being used in place of Arial can be found with the command

https://wiki.archlinux.org/title/Steam/Troubleshooting#Text_is_corrupt_or_missing
