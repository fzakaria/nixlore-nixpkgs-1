From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.lldbPlugins: drop llvm/clang rebuild
Date: Sat, 21 Dec 2024 11:33:20 +0000
Message-ID: <366401.c2558090532@nixpkgs.nixlore.dev>
In-Reply-To: <366401@nixpkgs.nixlore.dev>
References: <366401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366401#issuecomment-2558090532
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Source changes look reasonable. Tried to reproduce, but not seeing the intended effect? I'm on x86_64-linux but passing `--system aarch64-darwin` to `nix-instantiate`.
> 
> that shouldn't be an issue -- I can reproduce the same numbers when running on darwin or linux but I can't reproduce the ones you listed.

oh -- I see the issue. you're using `llvmPackages_19` and you need to just use `llvmPackages` which maps to `llvmPackages_16` which is what is used for the stdenv on master. this only effects darwin using the default `llvmPackages` the other ones are unaffected.
