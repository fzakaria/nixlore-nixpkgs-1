From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{13,14,15,16,17,18,git}: commonify the default.nix
Date: Sat, 03 Aug 2024 07:45:54 +0000
Message-ID: <325175.rc1702600805@nixpkgs.nixlore.dev>
In-Reply-To: <325175.rc1667750989@nixpkgs.nixlore.dev>
References: <325175@nixpkgs.nixlore.dev> <325175.rc1667750989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325175#discussion_r1702600805
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1523,12 +1523,6 @@ mapAliases ({
> [...]
>    # LLVM packages for (integration) testing that should not be used inside Nixpkgs:
>    llvmPackages_latest = llvmPackages_18;
> -  llvmPackages_git = recurseIntoAttrs (callPackage ../development/compilers/llvm/git {
> -    inherit (stdenvAdapters) overrideCC;
> -    buildLlvmTools = buildPackages.llvmPackages_git.tools;
> -    targetLlvmLibraries = targetPackages.llvmPackages_git.libraries or llvmPackages_git.libraries;
> -    targetLlvm = targetPackages.llvmPackages_git.llvm or llvmPackages_git.llvm;
> -  });

> Where is `linuxPackages_latest` in `aliases.nix`? I don't see it in there.

Sorry, I was mistaken about that.  It's not in aliases.nix — it's been prevented from being used in Nixpkgs entirely through consistent review, and providing an alternative linuxHeaders package that doesn't promise to be "latest", even though in practice we update it as soon as we can.
