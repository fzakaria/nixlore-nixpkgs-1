From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Wed, 04 Dec 2024 21:32:13 +0000
Message-ID: <360893.c2518603819@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2518603819
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

False alarm on ROCm 6 building, I forgot `nix-build` doesn't pull in my configs `config.rocmSupport = true;`  😅
With basically anything I do I get the error `error: unsupported option '-fzero-call-used-regs=used-gpr' for target 'amdgcn-amd-amdhsa'`

However, it SHOULD be possible. Building the arch-linux package in distrobox works just fine. Their [build script](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=adaptivecpp-git) doesn't do anything special. I think we might just need a slightly newer ROCm for some fixes? They use ROCm 6.2.4 and LLVM 18.1. We're on ROCm 6.0.2
