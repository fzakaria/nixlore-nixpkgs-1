From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-24.11] flake: fix `nix flake check --all-systems --no-build` again
Date: Fri, 04 Apr 2025 14:46:26 +0000
Message-ID: <396042.rc2028965918@nixpkgs.nixlore.dev>
In-Reply-To: <396042.patch.81605266411a@nixpkgs.nixlore.dev>
References: <396042@nixpkgs.nixlore.dev> <396042.patch.81605266411a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396042#discussion_r2028965918
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -96,18 +96,25 @@
> [...]
>                self.legacyPackages.${system}.stdenv.hostPlatform.isLinux
>                # Exclude power64 due to "libressl is not available on the requested hostPlatform" with hostPlatform being power64
>                && !self.legacyPackages.${system}.targetPlatform.isPower64
> -              # Exclude armv6l-linux due to "cannot bootstrap GHC on this platform ('armv6l-linux' with libc 'defaultLibc')"
> +              # Exclude armv6l-linux because "cannot bootstrap GHC on this platform ('armv6l-linux' with libc 'defaultLibc')"
>                && system != "armv6l-linux"
> -              # Exclude riscv64-linux due to "cannot bootstrap GHC on this platform ('riscv64-linux' with libc 'defaultLibc')"
> +              # Exclude riscv64-linux because "cannot bootstrap GHC on this platform ('riscv64-linux' with libc 'defaultLibc')"

cherry-pick check failed because these conditionals were already present in 24.11. IMO that's fine and expected.

(I didn't realize these 2 conditionals were already present in 24.11, and when I added the comments in the original PR, I used `because` instead of `due to` which caused the cherry-pick automation to fail lol)
