From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lime3ds
Date: Mon, 27 Jan 2025 13:21:04 +0000
Message-ID: <370978.c2615748735@nixpkgs.nixlore.dev>
In-Reply-To: <370978@nixpkgs.nixlore.dev>
References: <370978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370978#issuecomment-2615748735
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build seems to be broken because of boost again on latest unstable, different error (from `nix build nixpkgs#lime3ds`).
>
> I can create a separate issue if that would be prefered.
>
>
> ```
> error: builder for '/nix/store/lr3w5wfawv3za3cl8392fya5d2znc1n5-lime3ds-2119.1.drv' failed with exit code 2;
>        last 25 log lines:
>        > [ 86%] Building CXX object src/tests/CMakeFiles/tests.dir/audio_core/merryhime_3ds_audio/audio_test_biquad_filter.cpp.o
>        > /build/source/src/input_common/udp/client.cpp:111:18: error: 'io_service' in namespace 'boost::asio' does not name a type; did you mean 'use_service'?
>        >   111 |     boost::asio::io_service io_service;
>        >       |                  ^~~~~~~~~~
>        >       |                  use_service
>        > /build/source/src/input_common/udp/client.cpp: In constructor 'InputCommon::CemuhookUDP::Socket::Socket(const std::string&, u16, u8, u32, InputCommon::CemuhookUDP::SocketCallback)':
>        > /build/source/src/input_common/udp/client.cpp:32:48: error: 'io_service' was not declared in this scope
>        >    32 |         : callback(std::move(callback)), timer(io_service),
>        >       |                                                ^~~~~~~~~~
>        > /build/source/src/input_common/udp/client.cpp: In member function 'void InputCommon::CemuhookUDP::Socket::Stop()':
>        > /build/source/src/input_common/udp/client.cpp:46:9: error: 'io_service' was not declared in this scope
>        >    46 |         io_service.stop();
>        >       |         ^~~~~~~~~~
>        > /build/source/src/input_common/udp/client.cpp: In member function 'void InputCommon::CemuhookUDP::Socket::Loop()':
>        > /build/source/src/input_common/udp/client.cpp:50:9: error: 'io_service' was not declared in this scope
>        >    50 |         io_service.run();
>        >       |         ^~~~~~~~~~
>        > [ 86%] Linking CXX executable ../../bin/Release/tests
>        > At global scope:
>        > cc1plus: note: unrecognized command-line option '-Wno-unused-command-line-argument' may have been intended to silence earlier diagnostics
>        > make[2]: *** [src/input_common/CMakeFiles/input_common.dir/build.make:163: src/input_common/CMakeFiles/input_common.dir/udp/client.cpp.o] Error 1
>        > make[1]: *** [CMakeFiles/Makefile2:1836: src/input_common/CMakeFiles/input_common.dir/all] Error 2
>        > make[1]: *** Waiting for unfinished jobs....
>        > [ 86%] Built target tests
>        > make: *** [Makefile:146: all] Error 2
>        For full logs, run 'nix log /nix/store/lr3w5wfawv3za3cl8392fya5d2znc1n5-lime3ds-2119.1.drv'.
> ```
>

It's ok to use this issue, I'll look into it!
