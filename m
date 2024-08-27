From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naja: 0-unstable-2024-07-21 -> 0-unstable-2024-08-27, fix darwin
Date: Tue, 27 Aug 2024 14:05:39 +0000
Message-ID: <337288.c2312667645@nixpkgs.nixlore.dev>
In-Reply-To: <337288@nixpkgs.nixlore.dev>
References: <337288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337288#issuecomment-2312667645
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I understood from this error is that we have something A that depends on B and vice versa.

This is most likely because there were still some dirs that weren't changed to use the GnuInstalldirs (see [here](https://github.com/search?q=repo%3Anajaeda%2Fnaja+%22DESTINATION+lib%22&type=code)), so my best guess is that the `lib` output was depending on the non-GnuInstalldirs lib directory in the `out` output, but the latter also depends on the former.

Patching those, the program compiled correctly:

```nix
  postPatch = ''
    for dir in snl/CMakeLists.txt python/pyloader/CMakeLists.txt; do
      substituteInPlace src/snl/$dir \
        --replace-fail 'DESTINATION lib' 'DESTINATION ''${CMAKE_INSTALL_LIBDIR}' \
        --replace-fail 'DESTINATION include' 'DESTINATION ''${CMAKE_INSTALL_INCLUDEDIR}'
    done
  '';
```
