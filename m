From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openmpi: fix wrapperData on darwin platform
Date: Wed, 12 Mar 2025 14:14:40 +0000
Message-ID: <389036.rc1991598992@nixpkgs.nixlore.dev>
In-Reply-To: <389036.patch.2e4add7d1862@nixpkgs.nixlore.dev>
References: <389036@nixpkgs.nixlore.dev> <389036.patch.2e4add7d1862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389036#discussion_r1991598992
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -240,29 +238,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>          (lib.concatStringsSep "\n")
>        ]}
> -      # A symlink to $\{lib.getDev pmix}/bin/pmixcc upstreeam puts here as well
> -      # from some reason.
> -      moveToOutput "bin/pcc" "''${!outputDev}"
>  
>        # Handle informative binaries about the compilation
> -      for i in {prte,ompi,oshmem}_info; do

Could you explain these removals? Maybe they should belong to a separate commit that would explain them as well? I assume they apply to both Linux and Darwin platforms. If not, don't change these commands for Linux.
