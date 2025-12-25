From: "dmitmel" <dmitmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangd wrapper script breaks clangd for ARM by adding unwanted x86_64 include paths
Date: Thu, 25 Dec 2025 20:45:05 +0000
Message-ID: <348791.c3691733240@nixpkgs.nixlore.dev>
In-Reply-To: <348791@nixpkgs.nixlore.dev>
References: <348791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348791#issuecomment-3691733240
X-GitHub-Login: dmitmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountered this problem on my system when using `nixpkgs#gcc-arm-embedded`. Fixed it by including `libclang` instead of `clang-tools` in the system packages. `libclang` provides the clang-related tools without the wrapper. I feel like the wrapper exists in the first place to ensure that clangd uses the standard library from the compiler provided by the stdenv, so if you are working on a project and have a shell defined with `pkgs.mkShell`, I guess the expectation is that you would use the stdenv for arm-none-eabi instead of the system one. But oh well, installing `gcc-arm-embedded` and `libclang` side-by-side system-wide works fine for me. Although it does break analysis for other projects not using the ARM GCC, so for instance if I include `<assert.h>` it can't find it because it can't find the system GCC installation.
