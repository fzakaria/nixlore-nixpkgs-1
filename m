From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.llvm: refactor
Date: Thu, 20 Mar 2025 09:51:51 +0000
Message-ID: <389873.rc2005204543@nixpkgs.nixlore.dev>
In-Reply-To: <389873.patch.8b2100478002@nixpkgs.nixlore.dev>
References: <389873@nixpkgs.nixlore.dev> <389873.patch.8b2100478002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389873#discussion_r2005204543
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -82,29 +82,28 @@ in
>    shortVersion = lib.concatStringsSep "." (lib.take 1 (lib.splitString "." release_version));
>  
>    pname = "llvm";
> +in
> +
> +stdenv.mkDerivation (finalAttrs: {

Looks like something has gone wrong with a rebase — between the "move src" and "move shortVersion" there's a bogus extra `stdenv.mkDerivation` line.  Check that each commit evaluates.
