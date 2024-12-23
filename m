From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.libc: init at 20.0.0-unstable-2024-12-08
Date: Mon, 23 Dec 2024 06:48:51 +0000
Message-ID: <363449.rc1895322078@nixpkgs.nixlore.dev>
In-Reply-To: <363449.rc1894970400@nixpkgs.nixlore.dev>
References: <363449@nixpkgs.nixlore.dev> <363449.rc1894970400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363449#discussion_r1895322078
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libc/default.nix b/pkgs/development/compilers/llvm/common/libc/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +in
> +stdenv'.mkDerivation (finalAttrs: {
> +  inherit pname version patches;
> +
> +  src = src';
> +
> +  sourceRoot =
> +    if lib.versionOlder release_version "13" then null else "${finalAttrs.src.name}/runtimes";

Fixed
