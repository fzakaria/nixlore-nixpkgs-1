From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llama-cpp
Date: Sat, 30 Dec 2023 15:26:20 +0000
Message-ID: <272569.c1872548431@nixpkgs.nixlore.dev>
In-Reply-To: <272569@nixpkgs.nixlore.dev>
References: <272569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272569#issuecomment-1872548431
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /nix/store/fzlkaj1ax7gl655blfcr6zzvml1vx3bj-binutils-2.40/bin/ld: libllama.so: undefined reference to `cuMemGetAllocationGranu>
> collect2: error: ld returned 1 exit status

This is https://gitlab.kitware.com/cmake/cmake/-/issues/25536 (which is most likely not a cmake issue, but an error on nvidia's part). We've added a hostfix for the redist packages (e.g. `cuda_cudart` but not `cudatoolkit`): https://github.com/NixOS/nixpkgs/pull/276780
