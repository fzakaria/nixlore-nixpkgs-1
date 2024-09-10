From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: limine
Date: Tue, 10 Sep 2024 19:57:21 +0000
Message-ID: <304746.c2341902170@nixpkgs.nixlore.dev>
In-Reply-To: <304746@nixpkgs.nixlore.dev>
References: <304746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304746#issuecomment-2341902170
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made a more nixpkgs-like solution, I don't really like how the GNU/LLVM toolchains are currently mixed :/
https://github.com/NixOS/nixpkgs/pull/341087

tested
```
nix build .#limine -L && tree result/
nix build .#pkgsi686Linux.limine -L && tree result/
nix build .#pkgsCross.loongarch64-linux.limine -L && tree result/
nix build .#pkgsCross.aarch64-multiplatform.limine -L && tree result/
nix build .#pkgsCross.riscv64.limine -L && tree result/
```

and it builds but idk about darwin.
