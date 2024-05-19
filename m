From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: 1.4.287 -> 1.5.634
Date: Sun, 19 May 2024 22:55:54 +0000
Message-ID: <298758.c2119386232@nixpkgs.nixlore.dev>
In-Reply-To: <298758@nixpkgs.nixlore.dev>
References: <298758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298758#issuecomment-2119386232
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting a build error with the overlay:
```
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/298758/head:refs/nixpkgs-review/1
$ git worktree add /home/keenan/.cache/nixpkgs-review/pr-298758-1/nixpkgs 3f5dbb066792fedc1d8cd889fb60c7ac58444f6c
Preparing worktree (detached HEAD 3f5dbb066792)
Updating files: 100% (41127/41127), done.
HEAD is now at 3f5dbb066792 Merge pull request #312883 from christoph-heiss/floorp/update
$ git merge --no-commit --no-ff 60535327cfee93c99da29a7dbdebcc704b6934f3
Automatic merge went well; stopped before committing as requested
$ nix build --file /nix/store/n0ahhfycjdkwvzzr2sq8h8z71n2w5yzk-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path nixpkgs=/home/keenan/.cache/nixpkgs-review/pr-298758-1/nixpkgs nixpkgs-overlays=/tmp/tmpurgzhetp --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/keenan/.cache/nixpkgs-review/pr-298758-1/nixpkgs --argstr nixpkgs-config-path /tmp/tmpu0y7gcay.nix --argstr attrs-path /home/keenan/.cache/nixpkgs-review/pr-298758-1/attrs.nix
error: builder for '/nix/store/lw76ignrp1ny3zm9jfhnmyz4vaxmp4ia-mumble-1.5.634.drv' failed with exit code 2;
       last 25 log lines:
       > [ 42%] Building CXX object src/CMakeFiles/shared.dir/ServerResolverRecord.cpp.o
       > [ 42%] Building CXX object src/CMakeFiles/shared.dir/SSL.cpp.o
       > [ 43%] Building CXX object src/CMakeFiles/shared.dir/SSLLocks.cpp.o
       > [ 43%] Building CXX object src/CMakeFiles/shared.dir/Timer.cpp.o
       > [ 43%] Building CXX object src/CMakeFiles/shared.dir/UnresolvedServerAddress.cpp.o
       > [ 43%] Built target se
       > [ 43%] Building CXX object src/CMakeFiles/shared.dir/Version.cpp.o
       > [ 44%] Building CXX object src/CMakeFiles/shared.dir/VolumeAdjustment.cpp.o
       > [ 44%] Building CXX object src/CMakeFiles/shared.dir/crypto/CryptographicHash.cpp.o
       > [ 44%] Building CXX object src/CMakeFiles/shared.dir/crypto/CryptographicRandom.cpp.o
       > [ 44%] Building CXX object src/CMakeFiles/shared.dir/crypto/CryptStateOCB2.cpp.o
       > /build/source/src/MumbleProtocol.cpp: In instantiation of 'bool Mumble::Protocol::UDPDecoder<role>::decodeAudio_legacy(gsl::span<const unsigned char>, Mumble::Protocol::AudioCodec) [with Mumble::Protocol::Role role = Mumble::Protocol::Role::Client]':
       > /build/source/src/MumbleProtocol.cpp:885:2:   required from here
       > /build/source/src/MumbleProtocol.cpp:784:71: error: conversion from 'uint64_t' {aka 'long long unsigned int'} to 'gsl::span<unsigned char>::size_type' {aka 'unsigned int'} may change value [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wconversion-Werror=conversion8;;]
       >   784 |                 m_audioData.payload = gsl::span< byte >(payloadBegin, payloadSize);
       >       |                                                                       ^~~~~~~~~~~
       > /build/source/src/MumbleProtocol.cpp: In instantiation of 'bool Mumble::Protocol::UDPDecoder<role>::decodeAudio_legacy(gsl::span<const unsigned char>, Mumble::Protocol::AudioCodec) [with Mumble::Protocol::Role role = Mumble::Protocol::Role::Server]':
       > /build/source/src/MumbleProtocol.cpp:885:2:   required from here
       > /build/source/src/MumbleProtocol.cpp:784:71: error: conversion from 'uint64_t' {aka 'long long unsigned int'} to 'gsl::span<unsigned char>::size_type' {aka 'unsigned int'} may change value [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wconversion-Werror=conversion8;;]
       > [ 45%] Building CXX object src/CMakeFiles/shared.dir/__/3rdparty/arc4random/arc4random_uniform.cpp.o
       > cc1plus: all warnings being treated as errors
       > make[2]: *** [src/CMakeFiles/shared.dir/build.make:242: src/CMakeFiles/shared.dir/MumbleProtocol.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:1203: src/CMakeFiles/shared.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/lw76ignrp1ny3zm9jfhnmyz4vaxmp4ia-mumble-1.5.634.drv'.
error: 1 dependencies of derivation '/nix/store/4aw5ai8qwdmg5xhayg0447b7kqrcm39h-mumble-overlay-1.5.634.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pq8g5vk8grvlvjki8b57hidl65l3xlsv-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/298758

1 package failed to build:
mumble_overlay

5 packages built:
ioq3-scion ioquake3 mumble murmur quake3demo

error: build log of '/nix/store/4aw5ai8qwdmg5xhayg0447b7kqrcm39h-mumble-overlay-1.5.634.drv^*' is not available
error: build log of '/nix/store/3k3cngblka7pfrxhj3n901w7b8x8bg84-mumble-overlay-1.5.634' is not available
$ /nix/store/62nhzqm27dadv0czp5gqnnc38xfbi8k4-nix-2.18.2/bin/nix-shell --argstr system x86_64-linux --argstr nixpkgs-path /home/keenan/.cache/nixpkgs-review/pr-298758-1/nixpkgs --argstr nixpkgs-config-path /tmp/tmpu0y7gcay.nix --argstr attrs-path /home/keenan/.cache/nixpkgs-review/pr-298758-1/attrs.nix --nix-path nixpkgs=/home/keenan/.cache/nixpkgs-review/pr-298758-1/nixpkgs nixpkgs-overlays=/tmp/tmpurgzhetp /nix/store/n0ahhfycjdkwvzzr2sq8h8z71n2w5yzk-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix
```
