From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quartus-prime-lite: Unable to load Tk library
Date: Fri, 24 Jan 2025 08:08:02 +0000
Message-ID: <375852.c2611906033@nixpkgs.nixlore.dev>
In-Reply-To: <375852@nixpkgs.nixlore.dev>
References: <375852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375852#issuecomment-2611906033
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* I tried adding tk to targetPkgs and multiPkgs (because it's an FHS env, not a normal "run directly from the Nix store" package) but it didn't help.
* I saw that the unwrapped quartus package has libtk8.6.so in it, so I tried set LD_LIBRARY_PATH in the wrapped binaries to make sure it was found. Didn't help. Afterwards I noticed in strace that libtk8.6.so is found even without this change.
* I searched online and found https://github.com/codepainters/quartus13/commit/4051492bcdcde14ff373f6e6dbaca19c174a3e81 ("Added libxss1 and libxft2 to make RTL simulation start"), which seems promising. 
* I see in strace that quartus is looking for those two libs:
```
$ grep -i libxss quartus.strace
4080509 openat(AT_FDCWD, "/nix/store/bqibb4d2273cg13fzyc9n2xcry60102k-quartus-prime-lite-unwrapped-23.1std.1.993/quartus/linux64/libXss.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
4080509 openat(AT_FDCWD, "/nix/store/bqibb4d2273cg13fzyc9n2xcry60102k-quartus-prime-lite-unwrapped-23.1std.1.993/quartus/linux64/libXss.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
4080509 openat(AT_FDCWD, "/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/glibc-hwcaps/x86-64-v3/libXss.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
4080509 openat(AT_FDCWD, "/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/glibc-hwcaps/x86-64-v2/libXss.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
4080509 openat(AT_FDCWD, "/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libXss.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
4080509 openat(AT_FDCWD, "/nix/store/jnjv6jf8k0qpnqk4bqqziaf89f4l0v0r-xgcc-14-20241116-libgcc/lib/glibc-hwcaps/x86-64-v3/libXss.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
4080509 openat(AT_FDCWD, "/nix/store/jnjv6jf8k0qpnqk4bqqziaf89f4l0v0r-xgcc-14-20241116-libgcc/lib/glibc-hwcaps/x86-64-v2/libXss.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
4080509 openat(AT_FDCWD, "/nix/store/jnjv6jf8k0qpnqk4bqqziaf89f4l0v0r-xgcc-14-20241116-libgcc/lib/libXss.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
(NOT FOUND)

$ grep -i libxft quartus.strace
4079914 statx(AT_FDCWD, "/lib/libXft.so.2.3.8", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_BASIC_STATS, {stx_mask=STATX_BASIC_STATS|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0555, stx_size=123000, ...}) = 0
4079914 openat(AT_FDCWD, "/lib/libXft.so.2.3.8", O_RDONLY|O_LARGEFILE) = 4
4079914 statx(AT_FDCWD, "/lib/libXft.so", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_BASIC_STATS, {stx_mask=STATX_BASIC_STATS|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0555, stx_size=123000, ...}) = 0
4079914 statx(AT_FDCWD, "/lib/libXft.so.2", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_BASIC_STATS, {stx_mask=STATX_BASIC_STATS|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0555, stx_size=123000, ...}) = 0
4079914 statx(AT_FDCWD, "/lib/libXft.so.2", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_BASIC_STATS, {stx_mask=STATX_BASIC_STATS|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0555, stx_size=123000, ...}) = 0
4079914 statx(AT_FDCWD, "/lib/libXft.so.2.3.8", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_BASIC_STATS, {stx_mask=STATX_BASIC_STATS|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0555, stx_size=123000, ...}) = 0
4079914 statx(AT_FDCWD, "/lib32/libXft.so.2.3.8", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_BASIC_STATS, {stx_mask=STATX_BASIC_STATS|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0555, stx_size=123856, ...}) = 0
4079914 openat(AT_FDCWD, "/lib32/libXft.so.2.3.8", O_RDONLY|O_LARGEFILE) = 4
4079914 statx(AT_FDCWD, "/lib32/libXft.so", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_BASIC_STATS, {stx_mask=STATX_BASIC_STATS|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0555, stx_size=123856, ...}) = 0
4079914 statx(AT_FDCWD, "/lib32/libXft.so.2", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_BASIC_STATS, {stx_mask=STATX_BASIC_STATS|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0555, stx_size=123856, ...}) = 0
4079914 statx(AT_FDCWD, "/lib32/libXft.so.2", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_BASIC_STATS, {stx_mask=STATX_BASIC_STATS|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0555, stx_size=123856, ...}) = 0
4079914 statx(AT_FDCWD, "/lib32/libXft.so.2.3.8", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_BASIC_STATS, {stx_mask=STATX_BASIC_STATS|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0555, stx_size=123856, ...}) = 0
4080509 openat(AT_FDCWD, "/nix/store/bqibb4d2273cg13fzyc9n2xcry60102k-quartus-prime-lite-unwrapped-23.1std.1.993/quartus/linux64/libXft.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
4080509 openat(AT_FDCWD, "/nix/store/bqibb4d2273cg13fzyc9n2xcry60102k-quartus-prime-lite-unwrapped-23.1std.1.993/quartus/linux64/libXft.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
4080509 openat(AT_FDCWD, "/lib/libXft.so.2", O_RDONLY|O_CLOEXEC) = 5
(FOUND)
```
* I don't see libxss1 in nixpkgs. But if we package it, I think that'll fix quartus.
