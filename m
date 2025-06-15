From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Sun, 15 Jun 2025 05:53:10 +0000
Message-ID: <395169.c2973519908@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2973519908
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@simmsb using https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2954258226 for me the patch (2nd Hunk) to `src/ld/HeaderAndLoadCommands.hpp` currently fails, do I need to pin something?:
```
error: builder for '/nix/store/q542954jg5qmjzd5k5l89ryxnr3bzp2v-ld64-954.16.drv' failed with exit code 1;
       last 25 log lines:
       > patching file subprojects/libcodedirectory/libcodedirectory.c (renamed from src/ld/libcodedirectory.c)
       > patching file subprojects/libcodedirectory/libcodedirectory.h (renamed from src/ld/libcodedirectory.h)
       > patching file subprojects/libcodedirectory/meson.build
       > applying patch /nix/store/nfw5ir2x8z81h8gkkg17b9ysk0h1zzh3-0013-Set-the-version-string-in-the-build.patch
       > patching file src/ld/meson.build
       > applying patch /nix/store/855q8h6y2s570s7p5ipmbl74na7mfy3g-0014-Replace-corecrypto-and-CommonCrypto-with-OpenSSL.patch
       > patching file src/ld/LinkEdit.hpp
       > patching file src/ld/OutputFile.cpp
       > patching file subprojects/libcodedirectory/cs_blobs.h
       > patching file subprojects/libcodedirectory/libcodedirectory.c
       > applying patch /nix/store/a3msqmkfn0n8fm2pv1npcnnl04v5nsvk-0015-Add-libcd_is_blob_a_linker_signature-implementation.patch
       > patching file subprojects/libcodedirectory/libcodedirectory.c
       > patching file subprojects/libcodedirectory/libcodedirectory.h
       > applying patch /nix/store/7snfrwmnxcppi47dbd8yasc7yr9h3h3l-0016-Add-dyldinfo-to-the-ld64-build.patch
       > patching file src/other/meson.build
       > applying patch /nix/store/qbdkkqwjhs3pn1av8nv426i1mbr72rs7-0017-Fix-dyldinfo-build.patch
       > File src/other/dyldinfo.cpp is read-only; trying to patch anyway
       > patching file src/other/dyldinfo.cpp
       > applying patch /nix/store/p51vwfqqg4mpcbx7clmc0ijdzh9j2x2m-0018-Use-STL-containers-instead-of-LLVM-containers.patch
       > patching file src/abstraction/Containers.h
       > applying patch /nix/store/4mfvrbmld77j10mi10558w5zirlv4qjd-dedupe-rpath.patch
       > patching file src/ld/HeaderAndLoadCommands.hpp
       > Hunk #1 succeeded at 470 with fuzz 1.
       > Hunk #2 FAILED at 586.
       > 1 out of 3 hunks FAILED -- saving rejects to file src/ld/HeaderAndLoadCommands.hpp.rej
```
