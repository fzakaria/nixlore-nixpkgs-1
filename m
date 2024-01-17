From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsMusl.php
Date: Wed, 17 Jan 2024 16:21:15 +0000
Message-ID: <281584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281584
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. nix build .#pkgsMusl.php

### Build log

PHP fails to build because of extensions:

* [gettext](https://github.com/php/php-src/tree/master/ext/gettext) 
  - Errors as:
    - `/build/php-8.2.14/ext/gettext/libtool: line 6702: ldconfig: command not found`
    - logs: [pkgsMusl.php-gettext.log](https://github.com/NixOS/nixpkgs/files/13965625/pkgsMusl.php-gettext.log)

* [opcache](https://github.com/php/php-src/tree/master/ext/opcache)
  - Error as:
    - `/build/php-8.2.14/ext/opcache/libtool: line 6702: ldconfig: command not found`
    - logs: [pkgsMusl.php-opcache.txt](https://github.com/NixOS/nixpkgs/files/13965728/pkgsMusl.php-opcache.txt)

`ldconfig` usage happens at:
    -  https://github.com/php/php-src/blob/master/build/libtool.m4#L1709C19-L1709C19

From musl documentation:
> Q: Where is ldconfig?
> There isn’t one. You can specify the library search path by creating or editing the file /etc/ld-musl-$ARCH.path, where $ARCH is the string identifying your architecture (look at what /lib/ld-musl-*.so.1 uses if uncertain). Paths can be separated by newlines or colons. The environment variables LD_PRELOAD and LD_LIBRARY_PATH are also supported for one-off cases.

When both `gettext` and `opcache` extensions are commented, PHP builds fine.

Forgive my ignorance of PHP and ecosystem. I'm not a PHP user/programmer. Some application I use inherited PHP for whatever reason so I am here figuring out things along the way.

Ideally this `ldconfig` issue should be fixed.
But while broken, these modules should be:
  * marked broken for Musl
    - How to mark them broken individually?
  * disabled for Musl (so php can build without them)

Question of structure of things:
  - How to build these PHP modules in separate? Without having to build all PHP modules?
  - Can't PHP be built separately of these modules? And modules be composed somehow without breaking PHP? (As this is a partial failure and not a breakage of PHP fully, just two specific modules.)

### Notify maintainers

@NixOS/php 

### References
* https://git.alpinelinux.org/aports/tree/community/php82?h=master
* https://pkgs.alpinelinux.org/packages?name=php%3F%3F&branch=edge&repo=&arch=x86_64&maintainer=

From MUSL IRC:
* dalias: a script named ldconfig thats completely empty should satisfy that

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281584
