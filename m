From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.llvm: refactor
Date: Thu, 20 Mar 2025 00:30:29 +0000
Message-ID: <389873.rc2004541235@nixpkgs.nixlore.dev>
In-Reply-To: <389873.rc2003587291@nixpkgs.nixlore.dev>
References: <389873@nixpkgs.nixlore.dev> <389873.rc2003587291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389873#discussion_r2004541235
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -46,29 +46,28 @@ let
> [...]
> -  inherit pname version;
> +  pname = "llvm";
> +  inherit version;
>  
>    # TODO: simplify versionAtLeast condition for cmake and third-party via rebuild
>    src = if monorepoSrc != null then
> -    runCommand "${pname}-src-${version}" { inherit (monorepoSrc) passthru; } (''
> +    runCommand "${lib.removeSuffix "-manpages" finalAttrs.pname}-src-${version}" { inherit (monorepoSrc) passthru; } (''

Yeah, that would though I was thinking of kinda staging things towards a common subpackage module so we won't need to make as many `default.nix` files. I guess that should be a separate thing then.
