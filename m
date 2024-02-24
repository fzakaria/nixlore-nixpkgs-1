From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 389 -> 390
Date: Sat, 24 Feb 2024 16:06:12 +0000
Message-ID: <290264.c1962410648@nixpkgs.nixlore.dev>
In-Reply-To: <290264@nixpkgs.nixlore.dev>
References: <290264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290264#issuecomment-1962410648
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the primary hint is that the failure is not the test itself, but a chain of dependencies leading to it:

```
...
error: 2 dependencies of derivation '/nix/store/9cqsiasr0iyds34c310sm8sxqmbiw183-nixos-vm.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nj5klvgmb385nbxhswl52qz4gdc1bcy9-nixos-test-driver-terminal-emulator-xterm.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hm0dlj04wmy7xhdysmyjz4rnbaby3adz-nixos-test-driver-xterm.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wqgjvkmhrifj3j11ws2j9xl4qn841fdy-vm-test-run-xterm.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kgfvma25wghsl2z27kzk6ifzmgwg1839-vm-test-run-terminal-emulator-xterm.drv' failed to build
error: build of '/nix/store/kgfvma25wghsl2z27kzk6ifzmgwg1839-vm-test-run-terminal-emulator-xterm.drv', '/nix/store/wqgjvkmhrifj3j11ws2j9xl4qn841fdy-vm-test-run-xterm.drv' failed
```

https://logs.ofborg.org/logfile/nixos/nixpkgs.290264/a6e11fa1-48a3-4eca-9a8a-5e0077da55de shows us more detail (176MB!). I think that is the real failure:

```
$ grep '^error: builder' a6e11fa1-48a3-4eca-9a8a-5e0077da55de
error: builder for '/nix/store/42lg08k5fcy36wg2saxyan8fdm73w33r-protobuf-24.4.drv' failed with exit code 2;
```

Which is a `protobuf `build failure. Very unlikely to be related to `xterm` update:

```
In file included from /build/source/src/google/protobuf/unittest_lite.pb.cc:4:
/build/source/src/google/protobuf/unittest_lite.pb.h:4: error: unterminated #ifndef
    4 | #ifndef GOOGLE_PROTOBUF_INCLUDED_google_2fprotobuf_2funittest_5flite_2eproto_2epb_2eh
      |
```

It looks like a build system race condition where `unittest_lite.pb.h` is being used while it's written by a generator in another thread.
