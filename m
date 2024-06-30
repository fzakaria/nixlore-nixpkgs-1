From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: make getOutput work again (again)
Date: Sun, 30 Jun 2024 22:50:15 +0000
Message-ID: <323056.c2198789484@nixpkgs.nixlore.dev>
In-Reply-To: <323056@nixpkgs.nixlore.dev>
References: <323056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323056#issuecomment-2198789484
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  now needs to do ${getBin cuda_nvcc}/bin/nvcc. If you put the bin output first in the list however, ${cuda_nvcc}/bin/nvcc will continue to work and you also get the bin output by default if you nix-build.

The problem is there is now a certain automation in place related to https://github.com/ConnorBaker/cuda-redist-find-features/, and I'd much prefer to address that properly later. Also, I actually don't want people to use `${cuda_nvcc}/bin/nvcc`, I want `getExe'` to be the only public interface

> prefer to address that properly later

My current idea is that `cuda-redist-find-features` should actually use the name `out` instead of `bin` whenever `out` is otherwise empty (which is almost always for cudaPackages). CC @Atemu
