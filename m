From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{13,14,15,16,17,18,git}: commonify the default.nix
Date: Fri, 02 Aug 2024 08:15:49 +0000
Message-ID: <325175.rc1701479213@nixpkgs.nixlore.dev>
In-Reply-To: <325175.rc1667750989@nixpkgs.nixlore.dev>
References: <325175@nixpkgs.nixlore.dev> <325175.rc1667750989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325175#discussion_r1701479213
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

(For the same reason, e.g. linuxPackages_latest is in aliases.nix on purpose, because when it wasn't it created tension between keeping it up to date and keeping dependent packages working.)
