From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mumble: crash on launch (missing paths/libs?)
Date: Thu, 27 Mar 2025 07:00:38 +0000
Message-ID: <392992.c2756937714@nixpkgs.nixlore.dev>
In-Reply-To: <392992@nixpkgs.nixlore.dev>
References: <392992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392992#issuecomment-2756937714
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks innocent to me, but I also just had 10 minutes to look into it right now. :/

Maybe this does have a clue:

```log
openat(AT_FDCWD, "/nix/store/h77jn6fm5nll7yk3qk5m2k4qqnpf66a2-qtbase-5.15.16-bin/lib/qt-5.15.16/plugins/sqldrivers", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 20
openat(AT_FDCWD, "/nix/store/h77jn6fm5nll7yk3qk5m2k4qqnpf66a2-qtbase-5.15.16-bin/lib/qt-5.15.16/plugins/sqldrivers/libqsqlite.so", O_RDONLY|O_CLOEXEC) = 20
openat(AT_FDCWD, "/nix/store/h77jn6fm5nll7yk3qk5m2k4qqnpf66a2-qtbase-5.15.16-bin/lib/qt-5.15.16/plugins/sqldrivers/libqsqlmysql.so", O_RDONLY|O_CLOEXEC) = 20
openat(AT_FDCWD, "/nix/store/h77jn6fm5nll7yk3qk5m2k4qqnpf66a2-qtbase-5.15.16-bin/lib/qt-5.15.16/plugins/sqldrivers/libqsqlpsql.so", O_RDONLY|O_CLOEXEC) = 20
openat(AT_FDCWD, "/nix/store/h77jn6fm5nll7yk3qk5m2k4qqnpf66a2-qtbase-5.15.16-bin/lib/qt-5.15.16/plugins/sqldrivers/libqsqlite.so.avx2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/h77jn6fm5nll7yk3qk5m2k4qqnpf66a2-qtbase-5.15.16-bin/lib/qt-5.15.16/plugins/sqldrivers/libqsqlite.so", O_RDONLY|O_CLOEXEC) = 20
openat(AT_FDCWD, "/nix/store/x3wfgf914z4cvgrr6mnkyq4p81zzs50q-libpulseaudio-17.0/lib/libsqlite3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/xir78j1r5bk42jjxsszjwfx93sjc0d93-pipewire-1.4.1/lib/libsqlite3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/7b6fjan4kzyp3aw445hjqiwprm0jm6ni-pipewire-1.4.1-jack/lib/libsqlite3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/h77jn6fm5nll7yk3qk5m2k4qqnpf66a2-qtbase-5.15.16-bin/lib/qt-5.15.16/plugins/sqldrivers/../../../../../0dpiiqjmhq07s4n6b4zlmk9ny3g5y9vf-qtbase-5.15.16/lib/glibc-hwcaps/x86-64-v4/libsqlite3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/h77jn6fm5nll7yk3qk5m2k4qqnpf66a2-qtbase-5.15.16-bin/lib/qt-5.15.16/plugins/sqldrivers/../../../../../0dpiiqjmhq07s4n6b4zlmk9ny3g5y9vf-qtbase-5.15.16/lib/glibc-hwcaps/x86-64-v3/libsqlite3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/h77jn6fm5nll7yk3qk5m2k4qqnpf66a2-qtbase-5.15.16-bin/lib/qt-5.15.16/plugins/sqldrivers/../../../../../0dpiiqjmhq07s4n6b4zlmk9ny3g5y9vf-qtbase-5.15.16/lib/glibc-hwcaps/x86-64-v2/libsqlite3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/h77jn6fm5nll7yk3qk5m2k4qqnpf66a2-qtbase-5.15.16-bin/lib/qt-5.15.16/plugins/sqldrivers/../../../../../0dpiiqjmhq07s4n6b4zlmk9ny3g5y9vf-qtbase-5.15.16/lib/libsqlite3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/0dpiiqjmhq07s4n6b4zlmk9ny3g5y9vf-qtbase-5.15.16/lib/libsqlite3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/xijpnhg8mg0g4lahwrxdwylpcq7249gc-zlib-1.3.1/lib/libsqlite3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/kz7q992dqpfcbzi1ic9qdss1k7bcihnj-sqlite-3.48.0/lib/glibc-hwcaps/x86-64-v4/libsqlite3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/kz7q992dqpfcbzi1ic9qdss1k7bcihnj-sqlite-3.48.0/lib/glibc-hwcaps/x86-64-v3/libsqlite3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/kz7q992dqpfcbzi1ic9qdss1k7bcihnj-sqlite-3.48.0/lib/glibc-hwcaps/x86-64-v2/libsqlite3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/kz7q992dqpfcbzi1ic9qdss1k7bcihnj-sqlite-3.48.0/lib/libsqlite3.so.0", O_RDONLY|O_CLOEXEC) = 20
openat(AT_FDCWD, "$HOME/.local/share/Mumble/Mumble/mumble.sqlite", O_RDWR|O_CREAT|O_NOFOLLOW|O_CLOEXEC, 0644) = 20
openat(AT_FDCWD, "$HOME/.local/share/Mumble/Mumble/mumble.sqlite-journal", O_RDWR|O_CREAT|O_NOFOLLOW|O_CLOEXEC, 0600) = 21
```

This looks like the `libsqlite3.so.0` is searched in many locations and fails, but does eventually load, and then the database file is successfully opened.

Theory: QT-Fails, but mumble succeeds in opening the database? That would mean that the reason for the crash is perhaps somewhere else?
