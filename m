From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.llvm.clang: remove -nostdlibinc flag
Date: Fri, 03 Jan 2025 18:21:59 +0000
Message-ID: <370180.c2569640593@nixpkgs.nixlore.dev>
In-Reply-To: <370180@nixpkgs.nixlore.dev>
References: <370180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370180#issuecomment-2569640593
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, doing this in the wrapper doesn’t involve reusing the entire LLVM derivation. It’s just the `((cc.isClang or false) && !targetPlatform.isDarwin)` conditional in `pkgs/build-support/cc-wrapper/default.nix` that needs adjusting to also exclude ROCm. I’m happy to merge if that change is made.
