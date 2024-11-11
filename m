From: "lukash" <lukash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-tools: Improve wrapper script, add tests
Date: Mon, 11 Nov 2024 19:07:33 +0000
Message-ID: <354755.c2468852597@nixpkgs.nixlore.dev>
In-Reply-To: <354755@nixpkgs.nixlore.dev>
References: <354755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354755#issuecomment-2468852597
X-GitHub-Login: lukash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your work on this, @Patryk27.

To me the `--query-driver` detection also seems sketchy, as @iniw said, it's just a mask. The check will fail at least in the case where the `--query-driver` won't match the actual compiler that's used. Might work to an extent when the user knows what they're doing, but still will be quirky. There's likely no robust mechanism to achieve what NixOS needs in clangd.

Being ignorant of the circumstances, what's in `@clang@/nix-support/libc-cflags` (and the C++ equivalent thereof) and why is it needed?

Is there an easy way to test the PR? I have a copy of the clang-tools `default.nix` I made some time ago and hacked the wrapper, that works. But since then the way that `default.nix` is called has changed and simple drop-in of the code isn't working for me (I'm calling it like this in a flake: `my-clang-tools = nixpkgs.legacyPackages.${system}.callPackage ../clang-tools/clang-tools.nix {llvmPackages = pkgs.llvmPackages_18;};`). I'll try to figure it out when I have some time, but not sure when that'll be.
