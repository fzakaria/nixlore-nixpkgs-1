From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/freebsd: update x86_64-unknown-freebsd bootstrap-files
Date: Sat, 07 Sep 2024 15:36:49 +0000
Message-ID: <340265.c2335562159@nixpkgs.nixlore.dev>
In-Reply-To: <340265@nixpkgs.nixlore.dev>
References: <340265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340265#issuecomment-2335562159
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that there is currently an impurity using the bootstrap tarball.
So this works:

/nix/store/0z5r7nzysj1qr67y4dk25q0cn2kv3rvf-freebsd-boot-0-cc-18/bin/clang -o main main.c

But when running the build it does this: nix-build -A hello

```
building '/nix/store/jajf2hrhiss1d1l474ljmxiagskcpzsf-expand-response-params.drv'...
Running phase: unpackPhase
Running phase: patchPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
/nix/store/0z5r7nzysj1qr67y4dk25q0cn2kv3rvf-freebsd-boot-0-cc-18/bin/clang
/nix/store/nnrdjb3bfq1gl9hqzmy0ia1vq0vpl9zw-binutils/bin/ld: cannot find -lgcc: No such file or directory
clang: error: linker command failed with exit code 1 (use -v to see invocation)
```

So the linker in both cases add `-lgcc` but inside the nix build it will fail because there is no /usr/lib/libgcc
