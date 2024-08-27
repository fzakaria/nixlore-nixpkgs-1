From: "xtofalex" <xtofalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naja: 0-unstable-2024-07-21 -> 0-unstable-2024-08-27, fix darwin
Date: Tue, 27 Aug 2024 14:57:25 +0000
Message-ID: <337288.c2312801270@nixpkgs.nixlore.dev>
In-Reply-To: <337288@nixpkgs.nixlore.dev>
References: <337288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337288#issuecomment-2312801270
X-GitHub-Login: xtofalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for that.
Hope this is is fixed after: https://github.com/najaeda/naja/commit/cc7df7358a078a6d8dc6e6045ac1be2b78eb6341

> Le 27 août 2024 à 16:06, Fedi Jamoussi ***@***.***> a écrit :
>
>
> What I understood from this error is that we have something A that depends on B and vice versa.
>
> This is most likely because there were still some dirs that weren't changed to use the GnuInstalldirs (see here <https://github.com/search?q=repo%3Anajaeda%2Fnaja+%22DESTINATION+lib%22&type=code>), so my best guess is that the lib output was depending on the non-GnuInstalldirs lib directory in the out output, but the latter also depends on the former.
>
> Patching those, the program compiled correctly:
>
>   postPatch = ''
>     for dir in snl/CMakeLists.txt python/pyloader/CMakeLists.txt; do
>       substituteInPlace src/snl/$dir \
>         --replace-fail 'DESTINATION lib' 'DESTINATION ''${CMAKE_INSTALL_LIBDIR}' \
>         --replace-fail 'DESTINATION include' 'DESTINATION ''${CMAKE_INSTALL_INCLUDEDIR}'
>     done
>   '';
> Something odd, though, is that the lib and dev outputs are not linked:
>
> $ tree ./result
> ./result
> ├── bin
> │   └── naja_edit
> ├── cmake
> │   ├── FindNaja.cmake
> │   └── FindNajaVerilog.cmake
> └── share
>     └── naja
>         ├── primitives
>         │   ├── asap7_new.py
>         │   ├── asap7.py
>         │   ├── nangate45.py
>         │   ├── sg13g2.py
>         │   └── xilinx.py
>         └── snlif
>             ├── snl_common.capnp
>             ├── snl_implementation.capnp
>             └── snl_interface.capnp
>
> 7 directories, 11 files
> But I can build them separately:
>
> $ nix-build . -A naja.lib
> /nix/store/kp3haxm3djyg3an37rwja3myv7kzbchy-naja-0-unstable-2024-08-27-lib
> $ ls ./result-lib/lib
> libnaja_core.so  libnaja_opt.so          libnaja_snl_pyloader.so  libnaja_snl.so          libnaja_snl_visual.so  libyosys_liberty.a
> libnaja_dnl.so   libnaja_snl_liberty.so  libnaja_snl_python.so    libnaja_snl_verilog.so  libnaja_verilog.a      python
> —
> Reply to this email directly, view it on GitHub <https://github.com/NixOS/nixpkgs/pull/337288#issuecomment-2312667645>, or unsubscribe <https://github.com/notifications/unsubscribe-auth/AA3XTEOIWRB5NEN65AN3HPDZTSBUVAVCNFSM6AAAAABNCVTZYKVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDGMJSGY3DONRUGU>.
> You are receiving this because you were mentioned.
>
