From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mathematica: Qt issued a fatal error: Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.
Date: Wed, 31 Jan 2024 07:55:12 +0000
Message-ID: <284736.c1918570967@nixpkgs.nixlore.dev>
In-Reply-To: <284736@nixpkgs.nixlore.dev>
References: <284736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284736#issuecomment-1918570967
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can try one more thing: add whichever directory `libdbus-1.so` resides to `LD_LIBRARY_PATH`. For example,

```
export LD_LIBRARY_PATH=/nix/store/jnlxl2ry9y03vq4skhm26igfd84xwa93-dbus-1.14.10-lib/lib
```

After setting this, I saw a success in finding the file:

```
$ grep libdbus *
log.291058:openat(AT_FDCWD, "/nix/store/gyyrp2338bvqcb29fbz12alsf80gv8d4-mathematica-cuda-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/libdbus-1.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
log.291058:openat(AT_FDCWD, "/nix/store/gyyrp2338bvqcb29fbz12alsf80gv8d4-mathematica-cuda-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libdbus-1.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
log.291058:openat(AT_FDCWD, "/nix/store/np3cndfk53miqg2cilv7vfdxckga665h-gcc-13.2.0-lib/lib/libdbus-1.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
log.291058:openat(AT_FDCWD, "/nix/store/4znq11s8j9d29kj2l4qivl5pyhbbzy8q-zlib-1.3/lib/libdbus-1.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
log.291058:openat(AT_FDCWD, "/nix/store/jnlxl2ry9y03vq4skhm26igfd84xwa93-dbus-1.14.10-lib/lib/libdbus-1.so.3", O_RDONLY|O_CLOEXEC) = 4
```

Notice the last entry above. Please try it out. Does this fix the issue for you?
