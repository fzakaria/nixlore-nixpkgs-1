From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/aliases.nix: move llvmPackages_git back in
Date: Sun, 04 Aug 2024 02:32:54 +0000
Message-ID: <331880.rc1702979022@nixpkgs.nixlore.dev>
In-Reply-To: <331880.rc1702978199@nixpkgs.nixlore.dev>
References: <331880@nixpkgs.nixlore.dev> <331880.rc1702978199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331880#discussion_r1702979022
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -874,6 +874,8 @@ mapAliases ({
>    linuxPackages_testing_bcachefs = throw "'linuxPackages_testing_bcachefs' has been removed, please use 'linuxPackages_latest', any kernel version at least 6.7, or any other linux kernel with bcachefs support";
>    linux_testing_bcachefs = throw "'linux_testing_bcachefs' has been removed, please use 'linux_latest', any kernel version at least 6.7, or any other linux kernel with bcachefs support";
>  
> +  llvmPackages_git = (recurseIntoAttrs (callPackages ../development/compilers/llvm { })).git;

No, we will not be deprecating `llvmPackages_git`. Alyssa was just wanting it moved back into `aliases.nix` since the LLVM commonification moved it out of there.
