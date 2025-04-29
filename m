From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rspamd: build with vectorscan
Date: Tue, 29 Apr 2025 06:51:17 +0000
Message-ID: <370169.c2837675219@nixpkgs.nixlore.dev>
In-Reply-To: <370169@nixpkgs.nixlore.dev>
References: <370169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370169#issuecomment-2837675219
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to note that vectorscan nowadays (contrary to hyperscan) requires at least the sse4.2 instruction set, which is absent from core2 processors. In this case rspamd2 fails with
```
rspamd[29911]: Stack trace (most recent call last):
rspamd[29911]: #11   Object "[0xffffffffffffffff]", at 0xffffffffffffffff, in
rspamd[29911]: #10   Object "/nix/store/xmzspmgz7nv4v4b5l2yvy1vaszgz9c7k-rspamd-3.11.1/bin/rspamd", at 0x49598bccae4, in
rspamd[29911]: #9    Object "/nix/store/vbrdc5wgzn0w1zdp10xd2favkjn5fk7y-glibc-2.40-66/lib/libc.so.6", at 0x6f2bf462a538, in __libc_start_main
rspamd[29911]: #8    Object "/nix/store/vbrdc5wgzn0w1zdp10xd2favkjn5fk7y-glibc-2.40-66/lib/libc.so.6", at 0x6f2bf462a47d, in
rspamd[29911]: #7    Object "/nix/store/xmzspmgz7nv4v4b5l2yvy1vaszgz9c7k-rspamd-3.11.1/bin/rspamd", at 0x49598bcbd95, in main
rspamd[29911]: #6    Object "/nix/store/xmzspmgz7nv4v4b5l2yvy1vaszgz9c7k-rspamd-3.11.1/bin/rspamd", at 0x49598be5210, in
rspamd[29911]: #5    Object "/nix/store/xmzspmgz7nv4v4b5l2yvy1vaszgz9c7k-rspamd-3.11.1/lib/rspamd/librspamd-server.so", at 0x6f2bfad7eceb, in rspamd_config_read
rspamd[29911]: #4    Object "/nix/store/xmzspmgz7nv4v4b5l2yvy1vaszgz9c7k-rspamd-3.11.1/lib/rspamd/librspamd-server.so", at 0x6f2bfaea7e84, in rspamd_language_detector_init
rspamd[29911]: #3    Object "/nix/store/xmzspmgz7nv4v4b5l2yvy1vaszgz9c7k-rspamd-3.11.1/lib/rspamd/librspamd-server.so", at 0x6f2bfad3579f, in rspamd_multipattern_compile
rspamd[29911]: #2    Object "/nix/store/wzlphnzfq5gh2758bdfn0jqvy7z8c9c1-vectorscan-5.4.11/lib/libhs.so.5", at 0x6f2bf4e68a19, in hs_compile_multi
rspamd[29911]: #1    Object "/nix/store/wzlphnzfq5gh2758bdfn0jqvy7z8c9c1-vectorscan-5.4.11/lib/libhs.so.5", at 0x6f2bf4e67448, in
rspamd[29911]: #0    Object "/nix/store/wzlphnzfq5gh2758bdfn0jqvy7z8c9c1-vectorscan-5.4.11/lib/libhs.so.5", at 0x6f2bf4e6709e, in
rspamd[29911]: Illegal instruction (Illegal operand [0x6f2bf4e6709e])
```
reverting to hyperscan fix the issue but would be nice to have a better solution that doesn't require upgrading my old mail server.
