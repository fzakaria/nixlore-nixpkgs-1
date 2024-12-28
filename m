From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby-grpc: gcc-14 fixes
Date: Sat, 28 Dec 2024 06:25:25 +0000
Message-ID: <367783.c2564223837@nixpkgs.nixlore.dev>
In-Reply-To: <367783@nixpkgs.nixlore.dev>
References: <367783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367783#issuecomment-2564223837
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch was already upstreamed in [v1.65.0-pre1~90](https://github.com/grpc/grpc/commit/ecdb5caf831dfb46c59e89efe018782a64687220); attempting to apply it again after that causes errors.

```console
$ NIXPKGS_ALLOW_UNFREE=1 nix build -f . vagrant 
error: builder for '/nix/store/f6dvxxlbsnrl0c0b2v0ha8v6kj68b3kn-ruby3.3-grpc-1.68.1.drv' failed with exit code 1;
       last 9 log lines:
       > Running phase: unpackPhase
       > Unpacked gem: '/build/container/w7ra8z0kxy1n24vybyfbap1pclk7s8ih-grpc-1.68.1'
       > Running phase: patchPhase
       > applying patch /nix/store/m1mccpgnr5901sdrf764a9zmchy8pcac-gcc-14-fixes.patch
       > patching file third_party/boringssl-with-bazel/src/crypto/internal.h
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 2 out of 2 hunks ignored -- saving rejects to file third_party/boringssl-with-bazel/src/crypto/internal.h.rej
       For full logs, run 'nix-store -l /nix/store/f6dvxxlbsnrl0c0b2v0ha8v6kj68b3kn-ruby3.3-grpc-1.68.1.drv'.
error: 1 dependencies of derivation '/nix/store/2ic36mlzgvl67qcia33gylb52wbkhcc3-vagrant-2.4.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5bdmiki4k26c6m1gbl48bh871f7m7b8f-vagrant-2.4.3.drv' failed to build
```

- #368732
