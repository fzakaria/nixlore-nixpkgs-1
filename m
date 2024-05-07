From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zig.hook causes AccessDenied in development shells
Date: Tue, 07 May 2024 17:04:33 +0000
Message-ID: <270415.c2098916635@nixpkgs.nixlore.dev>
In-Reply-To: <270415@nixpkgs.nixlore.dev>
References: <270415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270415#issuecomment-2098916635
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cause is that `ZIG_GLOBAL_CACHE_DIR` is [set](https://github.com/NixOS/nixpkgs/blob/951e02301002a3100bf102bfb05272611633932e/pkgs/development/compilers/zig/setup-hook.sh#L5-L8) to a temporary directory in `/build` that no longer exists at the time of entering the devshell. This forces users to [manually unset](https://github.com/input-output-hk/cizero/blob/170864f95c684969d6c5741c6ad2d8de722b3dcd/nix/devShells.nix#L29) that env variable to make their devshell usable.
