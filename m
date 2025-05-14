From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] {SDL2_classic, sdl2-compat}: add passthru.sdlLibs
Date: Wed, 14 May 2025 21:48:30 +0000
Message-ID: <407174.r2841589457@nixpkgs.nixlore.dev>
In-Reply-To: <407174@nixpkgs.nixlore.dev>
References: <407174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407174#pullrequestreview-2841589457
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i feel like i've led us towards a dead end with the `passthru.sdlLibs` idea, due to it being incompatible with cross unless we reach for `__splicedPackages`


testing on this PR:
```
nix-repl> pkgsCross.aarch64-multiplatform.SDL2_image.override { SDL2 = SDL2_classic; enableSTB = false; }
«derivation /nix/store/r41dgbbw1jqfnjpmhssrdf9blwyrj6kx-SDL2_image-aarch64-unknown-linux-gnu-2.8.8.drv»

nix-repl> pkgsCross.aarch64-multiplatform.SDL2_classic.sdlLibs.SDL2_image.override { enableSTB = false; }
«derivation /nix/store/2g4kb5y2mi565frknxn2q6s4h5kxgbk0-SDL2_image-aarch64-unknown-linux-gnu-2.8.8.drv»
```

more in 
* https://github.com/NixOS/nixpkgs/issues/204303
