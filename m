From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: 2.0.0 -> 2.2.2
Date: Sun, 21 Apr 2024 20:08:41 +0000
Message-ID: <302427.c2068184011@nixpkgs.nixlore.dev>
In-Reply-To: <302427@nixpkgs.nixlore.dev>
References: <302427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302427#issuecomment-2068184011
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with nor have access to darwin, but as I understand the darwin build sandbox is lacking. Perhaps it passes on your machine since the dyld check is able to match with a dylib on your system that the ofborg builders don't have installed?

Comparing the fixupPhase output in the full logs: https://logs.ofborg.org/?attempt_id=e65c3bce-5f6e-450f-9be7-f390bfbb6790&key=nixos%2Fnixpkgs.302427

x86_64-darwin:

```
/nix/store/h7rmvcdf3vlizf0nzjadxy18vh60ngin-libtorch-2.2.2/lib/libtorch_python.dylib: fixing dylib
/nix/store/h7rmvcdf3vlizf0nzjadxy18vh60ngin-libtorch-2.2.2/lib/libbackend_with_compiler.dylib: fixing dylib
/nix/store/h7rmvcdf3vlizf0nzjadxy18vh60ngin-libtorch-2.2.2/lib/libtorch.dylib: fixing dylib
/nix/store/h7rmvcdf3vlizf0nzjadxy18vh60ngin-libtorch-2.2.2/lib/libtorch_global_deps.dylib: fixing dylib
/nix/store/h7rmvcdf3vlizf0nzjadxy18vh60ngin-libtorch-2.2.2/lib/libiomp5.dylib: fixing dylib
/nix/store/h7rmvcdf3vlizf0nzjadxy18vh60ngin-libtorch-2.2.2/lib/libtorch_cpu.dylib: fixing dylib
/nix/store/h7rmvcdf3vlizf0nzjadxy18vh60ngin-libtorch-2.2.2/lib/libjitbackend_test.dylib: fixing dylib
/nix/store/h7rmvcdf3vlizf0nzjadxy18vh60ngin-libtorch-2.2.2/lib/libc10.dylib: fixing dylib
/nix/store/h7rmvcdf3vlizf0nzjadxy18vh60ngin-libtorch-2.2.2/lib/libtorchbind_test.dylib: fixing dylib
/nix/store/h7rmvcdf3vlizf0nzjadxy18vh60ngin-libtorch-2.2.2/lib/libshm.dylib: fixing dylib
```

aarch64-darwin:

```
/nix/store/2cfbhxddvg39fc6ldqk0kk7qs7vgrigz-libtorch-2.2.2/lib/libtorch_python.dylib: fixing dylib
/nix/store/2cfbhxddvg39fc6ldqk0kk7qs7vgrigz-libtorch-2.2.2/lib/libtorch.dylib: fixing dylib
/nix/store/2cfbhxddvg39fc6ldqk0kk7qs7vgrigz-libtorch-2.2.2/lib/libtorch_global_deps.dylib: fixing dylib
/nix/store/2cfbhxddvg39fc6ldqk0kk7qs7vgrigz-libtorch-2.2.2/lib/libtorch_cpu.dylib: fixing dylib
/nix/store/2cfbhxddvg39fc6ldqk0kk7qs7vgrigz-libtorch-2.2.2/lib/libc10.dylib: fixing dylib
/nix/store/2cfbhxddvg39fc6ldqk0kk7qs7vgrigz-libtorch-2.2.2/lib/libshm.dylib: fixing dylib
```

Some seem to be missing
