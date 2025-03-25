From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {llvm,triton-llvm}: fix nondeterministic hang
Date: Tue, 25 Mar 2025 03:00:15 +0000
Message-ID: <392651.rc2011212227@nixpkgs.nixlore.dev>
In-Reply-To: <392651.patch.b2be4d482b24@nixpkgs.nixlore.dev>
References: <392651@nixpkgs.nixlore.dev> <392651.patch.b2be4d482b24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392651#discussion_r2011212227
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -112,6 +112,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    patches =
>      lib.optional (lib.versionOlder release_version "14") ./llvm-config-link-static.patch
> +    # Fix tests nondeterministically hanging: https://github.com/llvm/llvm-project/pull/132861
> +    ++ lib.optional (lib.versionAtLeast release_version "17") ./llvm-exegesis-timeout.patch

Please use `getVersionFile` and attach it to `pkgs/development/compilers/llvm/common/patches.nix`.
