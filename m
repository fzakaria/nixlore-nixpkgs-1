From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: Split tablegen into its own derivation
Date: Wed, 11 Dec 2024 20:53:58 +0000
Message-ID: <362384.rc1880969002@nixpkgs.nixlore.dev>
In-Reply-To: <362384.rc1879394070@nixpkgs.nixlore.dev>
References: <362384@nixpkgs.nixlore.dev> <362384.rc1879394070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362384#discussion_r1880969002
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -382,7 +382,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DCAN_TARGET_i386=false"
>    ] ++ optionals ((stdenv.hostPlatform != stdenv.buildPlatform) && !(stdenv.buildPlatform.canExecute stdenv.hostPlatform)) [

Ha. My mistake here, and your bringing my attention to it made me spot the cross compiling logic immediately below. Is the whole PR bogus, again? It appears that with that kind of approach, we could allow LLVM to build its own tablegen within the derivation even for cross. (Perhaps with a bit of extension required to make it happen in the other non-`llvmPackages.llvm ` derivations).

I'm divided. Both ways have their pros and cons.

From a cursory read of the llvm cmake it looks to me as though passing CMAKE_CROSSCOMPILING may defeat LLVM_TABLEGEN. At least the worst this does is to cause a rebuild of tablegen within a cross-compiled LLVM, which seems to me something that can be fixed in a future PR.
