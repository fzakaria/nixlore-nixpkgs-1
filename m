From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: build with llvm 16
Date: Sat, 28 Oct 2023 10:34:50 +0000
Message-ID: <263936.c1783773369@nixpkgs.nixlore.dev>
In-Reply-To: <263936@nixpkgs.nixlore.dev>
References: <263936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263936#issuecomment-1783773369
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libclc` fails on x86_64-linux now, but mesa builds on aarch64-linux.

```
libclc> [2850/2871] Generating spirv-mesa3d-.spv
libclc> FAILED: spirv-mesa3d-.spv /build/source/libclc/build/spirv-mesa3d-.spv 
libclc> cd /build/source/libclc/build && /nix/store/cc9fzrwdgsv4xsxq6yadzc57h06b4xls-SPIRV-LLVM-Translator-unstable-2022-05-04/bin/llvm-spirv --spirv-max-version=1.1 -o spirv-mesa3d-.spv builtins.link.spirv-mesa3d-.bc
libclc> Invalid value (Producer: 'LLVM16.0.6' Reader: 'LLVM 11.1.0')
libclc> [2851/2871] Generating builtins.opt.cypress-r600--.bc
libclc> [2852/2871] Generating builtins.opt.cedar-r600--.bc
libclc> [2853/2871] Generating builtins.opt.barts-r600--.bc
libclc> [2854/2871] Generating builtins.opt.cayman-r600--.bc
libclc> [2855/2871] Generating builtins.opt.nvptx64--nvidiacl.bc
libclc> ninja: build stopped: subcommand failed.
