From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mathematica: Qt issued a fatal error: Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.
Date: Tue, 30 Jan 2024 18:31:08 +0000
Message-ID: <284736.c1917652232@nixpkgs.nixlore.dev>
In-Reply-To: <284736@nixpkgs.nixlore.dev>
References: <284736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284736#issuecomment-1917652232
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `strace -f`, I found out several `libdbus-1.so.3` locations that it tried to open:

part of output of strace
```
[pid 104074] openat(AT_FDCWD, "/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/libdbus-1.so.3", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 104082] <... set_robust_list resumed>) = 0
[pid 104074] <... openat resumed>)      = -1 ENOENT (No such file or directory)
[pid 104082] rt_sigprocmask(SIG_SETMASK, [],  <unfinished ...>
[pid 104074] openat(AT_FDCWD, "/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libdbus-1.so.3", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 104082] <... rt_sigprocmask resumed>NULL, 8) = 0
[pid 104074] <... openat resumed>)      = -1 ENOENT (No such file or directory)
[pid 104082] mmap(NULL, 134217728, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0 <unfinished ...>
[pid 104074] openat(AT_FDCWD, "/nix/store/np3cndfk53miqg2cilv7vfdxckga665h-gcc-13.2.0-lib/lib/libdbus-1.so.3", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 104082] <... mmap resumed>)        = 0x7fc3fefff000
[pid 104074] <... openat resumed>)      = -1 ENOENT (No such file or directory)
[pid 104082] munmap(0x7fc3fefff000, 16781312 <unfinished ...>
[pid 104074] openat(AT_FDCWD, "/nix/store/4znq11s8j9d29kj2l4qivl5pyhbbzy8q-zlib-1.3/lib/libdbus-1.so.3", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 104082] <... munmap resumed>)      = 0
[pid 104074] <... openat resumed>)      = -1 ENOENT (No such file or directory)
[pid 104082] munmap(0x7fc404000000, 50327552 <unfinished ...>
[pid 104074] openat(AT_FDCWD, "/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Components/WSMCore/SystemModeler/SystemFiles/Libraries/Linux-x86-64/libdbus-1.so.3", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 104082] <... munmap resumed>)      = 0
[pid 104074] <... openat resumed>)      = -1 ENOENT (No such file or directory)
[pid 104082] mprotect(0x7fc400000000, 135168, PROT_READ|PROT_WRITE <unfinished ...>
[pid 104074] openat(AT_FDCWD, "/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Links/Databases/Python/executables/Linux-x86-64/distribution/libdbus-1.so.3", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 104082] <... mprotect resumed>)    = 0
[pid 104074] <... openat resumed>)      = -1 ENOENT (No such file or directory)
[pid 104082] eventfd2(0, EFD_CLOEXEC|EFD_NONBLOCK <unfinished ...>
[pid 104074] openat(AT_FDCWD, "/nix/store/7jiqcrg061xi5clniy7z5pvkc4jiaqav-glibc-2.38-27/lib/libdbus-1.so.3", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 104082] <... eventfd2 resumed>)    = 4
[pid 104074] <... openat resumed>)      = -1 ENOENT (No such file or directory)
[pid 104082] prctl(PR_SET_NAME, "QDBusConnection"... <unfinished ...>
[pid 104074] openat(AT_FDCWD, "/nix/store/bncqz1jnd3mkssg2rbx3qgqy55bi0m7g-xgcc-13.2.0-libgcc/lib/glibc-hwcaps/x86-64-v3/libdbus-1.so.3", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 104082] <... prctl resumed>)       = 0
[pid 104074] <... openat resumed>)      = -1 ENOENT (No such file or directory)
[pid 104082] clock_gettime(CLOCK_MONOTONIC,  <unfinished ...>
[pid 104074] newfstatat(AT_FDCWD, "/nix/store/bncqz1jnd3mkssg2rbx3qgqy55bi0m7g-xgcc-13.2.0-libgcc/lib/glibc-hwcaps/x86-64-v3/",  <unfinished ...>
[pid 104082] <... clock_gettime resumed>{tv_sec=47276, tv_nsec=680219443}) = 0
[pid 104074] <... newfstatat resumed>0x7ffe39029960, 0) = -1 ENOENT (No such file or directory)
[pid 104082] ppoll([{fd=4, events=POLLIN}], 1, NULL, NULL, 8 <unfinished ...>
[pid 104074] openat(AT_FDCWD, "/nix/store/bncqz1jnd3mkssg2rbx3qgqy55bi0m7g-xgcc-13.2.0-libgcc/lib/glibc-hwcaps/x86-64-v2/libdbus-1.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] newfstatat(AT_FDCWD, "/nix/store/bncqz1jnd3mkssg2rbx3qgqy55bi0m7g-xgcc-13.2.0-libgcc/lib/glibc-hwcaps/x86-64-v2/", 0x7ffe39029960, 0) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/bncqz1jnd3mkssg2rbx3qgqy55bi0m7g-xgcc-13.2.0-libgcc/lib/libdbus-1.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] newfstatat(AT_FDCWD, "/nix/store/bncqz1jnd3mkssg2rbx3qgqy55bi0m7g-xgcc-13.2.0-libgcc/lib/", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
[pid 104074] openat(AT_FDCWD, "/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/libdbus-1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libdbus-1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/np3cndfk53miqg2cilv7vfdxckga665h-gcc-13.2.0-lib/lib/libdbus-1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/4znq11s8j9d29kj2l4qivl5pyhbbzy8q-zlib-1.3/lib/libdbus-1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Components/WSMCore/SystemModeler/SystemFiles/Libraries/Linux-x86-64/libdbus-1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Links/Databases/Python/executables/Linux-x86-64/distribution/libdbus-1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/7jiqcrg061xi5clniy7z5pvkc4jiaqav-glibc-2.38-27/lib/libdbus-1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/bncqz1jnd3mkssg2rbx3qgqy55bi0m7g-xgcc-13.2.0-libgcc/lib/libdbus-1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/7jiqcrg061xi5clniy7z5pvkc4jiaqav-glibc-2.38-27/share/locale/locale.alias", O_RDONLY|O_CLOEXEC) = 6
[pid 104074] newfstatat(6, "", {st_mode=S_IFREG|0444, st_size=2998, ...}, AT_EMPTY_PATH) = 0
[pid 104074] read(6, "# Locale name alias data base.\n#"..., 4096) = 2998
[pid 104074] read(6, "", 4096)          = 0
[pid 104074] close(6)                   = 0
[pid 104074] openat(AT_FDCWD, "/nix/store/7jiqcrg061xi5clniy7z5pvkc4jiaqav-glibc-2.38-27/share/locale/en_US.UTF-8/LC_MESSAGES/libc.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/7jiqcrg061xi5clniy7z5pvkc4jiaqav-glibc-2.38-27/share/locale/en_US.utf8/LC_MESSAGES/libc.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/7jiqcrg061xi5clniy7z5pvkc4jiaqav-glibc-2.38-27/share/locale/en_US/LC_MESSAGES/libc.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/7jiqcrg061xi5clniy7z5pvkc4jiaqav-glibc-2.38-27/share/locale/en.UTF-8/LC_MESSAGES/libc.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/7jiqcrg061xi5clniy7z5pvkc4jiaqav-glibc-2.38-27/share/locale/en.utf8/LC_MESSAGES/libc.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/7jiqcrg061xi5clniy7z5pvkc4jiaqav-glibc-2.38-27/share/locale/en/LC_MESSAGES/libc.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/libdbus-1.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libdbus-1.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/np3cndfk53miqg2cilv7vfdxckga665h-gcc-13.2.0-lib/lib/libdbus-1.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/4znq11s8j9d29kj2l4qivl5pyhbbzy8q-zlib-1.3/lib/libdbus-1.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Components/WSMCore/SystemModeler/SystemFiles/Libraries/Linux-x86-64/libdbus-1.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Links/Databases/Python/executables/Linux-x86-64/distribution/libdbus-1.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/7jiqcrg061xi5clniy7z5pvkc4jiaqav-glibc-2.38-27/lib/libdbus-1.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/bncqz1jnd3mkssg2rbx3qgqy55bi0m7g-xgcc-13.2.0-libgcc/lib/libdbus-1.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/libdbus-1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libdbus-1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/np3cndfk53miqg2cilv7vfdxckga665h-gcc-13.2.0-lib/lib/libdbus-1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/4znq11s8j9d29kj2l4qivl5pyhbbzy8q-zlib-1.3/lib/libdbus-1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Components/WSMCore/SystemModeler/SystemFiles/Libraries/Linux-x86-64/libdbus-1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Links/Databases/Python/executables/Linux-x86-64/distribution/libdbus-1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/7jiqcrg061xi5clniy7z5pvkc4jiaqav-glibc-2.38-27/lib/libdbus-1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/bncqz1jnd3mkssg2rbx3qgqy55bi0m7g-xgcc-13.2.0-libgcc/lib/libdbus-1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/libdbus-1.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libdbus-1.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/np3cndfk53miqg2cilv7vfdxckga665h-gcc-13.2.0-lib/lib/libdbus-1.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/4znq11s8j9d29kj2l4qivl5pyhbbzy8q-zlib-1.3/lib/libdbus-1.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Components/WSMCore/SystemModeler/SystemFiles/Libraries/Linux-x86-64/libdbus-1.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Links/Databases/Python/executables/Linux-x86-64/distribution/libdbus-1.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/7jiqcrg061xi5clniy7z5pvkc4jiaqav-glibc-2.38-27/lib/libdbus-1.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/bncqz1jnd3mkssg2rbx3qgqy55bi0m7g-xgcc-13.2.0-libgcc/lib/libdbus-1.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/libdbus-1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libdbus-1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/np3cndfk53miqg2cilv7vfdxckga665h-gcc-13.2.0-lib/lib/libdbus-1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/4znq11s8j9d29kj2l4qivl5pyhbbzy8q-zlib-1.3/lib/libdbus-1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Components/WSMCore/SystemModeler/SystemFiles/Libraries/Linux-x86-64/libdbus-1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Links/Databases/Python/executables/Linux-x86-64/distribution/libdbus-1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/7jiqcrg061xi5clniy7z5pvkc4jiaqav-glibc-2.38-27/lib/libdbus-1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 104074] openat(AT_FDCWD, "/nix/store/bncqz1jnd3mkssg2rbx3qgqy55bi0m7g-xgcc-13.2.0-libgcc/lib/libdbus-1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
```
