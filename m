From: "tytso" <tytso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e2fsprogs: support mkfs.ext4 -d with libarchive
Date: Sun, 15 Jun 2025 10:47:10 +0000
Message-ID: <408333.c2973651276@nixpkgs.nixlore.dev>
In-Reply-To: <408333@nixpkgs.nixlore.dev>
References: <408333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408333#issuecomment-2973651276
X-GitHub-Login: tytso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've accepted the upstream pull request, but I needed to make a number of other changes so that MacOS builds would actually *find* libarchive's header file --- and then I discovered that dlopen(3) support on MacOS doesn't work well....   So dynamic linking for libarchive in MacOS has been disabled unless someone can tell me how to make it work correctly.  (See commit description for more details.)

By the way, if you don't want to use dlopen(3) and just statically link libarchive, you can just configure e2fsprogs with --with-libarchive=direct.   Different distributions have different policies about dynamic linking; Debian for example strongly preferrs dynamic linking so that if there is a security fix in a dependent library, the other packages pick up automatically without requiring a rebuild of all packages depending on that library, and then requiring systems to install potentially hundreds of rebuilt binary packages.    Of course, "modern" languages that are supposed to be more "secure", like Rust, require static linking and all of the downsides that go with it.   I guess "modern" programmers are unable to maintain ABI backwards compatibility, so "modern" languages have given up on dynamic linking.  Given how well modern OS's like MacOS supports dlopen(3), one can see the rationale behind that approach.   Anyway do whatever you want with NixOS, e2fsprogs supports both approaches.

commit 386e7db5e6d87e42001803de314d6568105cd8ee
Author: Theodore Ts'o <tytso@mit.edu>
Date:   Sun Jun 15 06:30:05 2025 -0400

    Use static linking for libarchive by default on MacOS

    Apparently dlopen() path searching doesn't work or is unreliable on
    MacOS; it appears to not search LD_LIBRARY_PATH, DYLD_LIBRARY_PATH, or
    DYLD_FALLBACK_LIBRARY_PATH as documented by the dlopen(3) man page.
    Furthmore setting any of these variables to include /opt/local/lib,
    which is where MacPort drops libarchive.13.dylib, can cause all manner
    of warnings when running other dynamically linked programs, such as
    "grep".  What a mess.  It appears dlopen(2) support in MacOS is a
    disaster, and it's not really needed since we don't care about the
    size of mke2fs on installation media on non-Linux systems.  So default
    to using --with-libarchive=direct for MacOS.

    Signed-off-by: Theodore Ts'o <tytso@mit.edu>
