From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/python3Packages: pytest segfaults across multiple packages on Apple silicon
Date: Sat, 12 Jul 2025 22:16:44 +0000
Message-ID: <423831.c3066117802@nixpkgs.nixlore.dev>
In-Reply-To: <423831@nixpkgs.nixlore.dev>
References: <423831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423831#issuecomment-3066117802
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, per https://github.com/pytorch/pytorch/issues/149201#issuecomment-2776842320 the failure happens when we have two copies of libomp (OpenMP) loaded at the same time. This is happening in `gpytorch`:
```sh
       0x10ff20000 -        0x10ffbffff libomp.dylib (*) <c5c91a03-b2a7-3190-ba30-c18937ab5872> /Volumes/VOLUME/*/libomp.dylib

       0x35b5d8000 -        0x35b677fff libomp.dylib (*) <c5c91a03-b2a7-3190-ba30-c18937ab5872> /Volumes/VOLUME/*/libomp.dylib
```
The derivation adds `openmp` in two places:
`++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ]`
`++ lib.optionals rocmSupport [ rocmPackages.llvm.openmp ]`

@reckenrode and I are considering the options to fix this. We'll need to choose one or the other at build time depending on the options.
