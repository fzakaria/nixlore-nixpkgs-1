From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils-unwrapped-all-targets: per-target gas
Date: Tue, 01 Jul 2025 17:25:20 +0000
Message-ID: <394294.c3024921703@nixpkgs.nixlore.dev>
In-Reply-To: <394294@nixpkgs.nixlore.dev>
References: <394294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394294#issuecomment-3024921703
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having trouble getting binutils compiling on aarch64-darwin after this change. It doesn't look like hydra was able to build it either, it's not in the public nix cache.
```
$ nix eval --system aarch64-darwin --raw github:NixOS/nixpkgs/nixos-25.05#binutils
/nix/store/x493kmkk58m14hhwbf0rc4qrr3dz1r7x-binutils-wrapper-2.44
$ curl https://cache.nixos.org/x493kmkk58m14hhwbf0rc4qrr3dz1r7x.narinfo
200

$ nix eval --system aarch64-darwin --raw github:NixOS/nixpkgs#binutils
/nix/store/a96p57didspcdhq800y4cwhrb13xz8v5-binutils-wrapper-2.44
$ curl https://cache.nixos.org/82lcz4995y31y2xjk59bn0fbfxg08c9v.narinfo
404
```
