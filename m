From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.libc: init at 20.0.0-unstable-2024-12-08
Date: Mon, 03 Feb 2025 12:08:02 +0000
Message-ID: <363449.rc1939270765@nixpkgs.nixlore.dev>
In-Reply-To: <363449.patch.f72b341556cf@nixpkgs.nixlore.dev>
References: <363449@nixpkgs.nixlore.dev> <363449.patch.f72b341556cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363449#discussion_r1939270765
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9163,6 +9163,9 @@ with pkgs;
>      else if name == "nblibc" then targetPackages.netbsd.libc or netbsd.libc
>      else if name == "wasilibc" then targetPackages.wasilibc or wasilibc
>      else if name == "relibc" then targetPackages.relibc or relibc
> +    else if name == "llvm" then
> +      # Use llvmPackages_git until LLVM 20 is the default.
> +      targetPackages.llvmPackages_git.libc or llvmPackages_git.libc

I would have expected CI to catch this, but it seems to have broken in the transition away from OfBorg for evaluation.  llvmPackages_git is defined in aliases.nix, with the intention that things in Nixpkgs should not be relying on it — it's only there for external users.  This causes breakage when trying to do a full Nixpkgs evaluation (a context in which aliases basically have to be disabled or you get removed package throws etc.).

LLVM 20 is coming out soon, so I guess we can fix it then, but going forward until CI is fixed we need to try to remember that llvmPackages_git is not supposed to be used inside Nixpkgs.
