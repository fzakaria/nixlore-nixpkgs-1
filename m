From: "ali-abrar" <ali-abrar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: move packages into their own modules
Date: Mon, 22 Apr 2024 14:54:22 +0000
Message-ID: <305864.rc1574899718@nixpkgs.nixlore.dev>
In-Reply-To: <305864.rc1573999537@nixpkgs.nixlore.dev>
References: <305864@nixpkgs.nixlore.dev> <305864.rc1573999537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305864#discussion_r1574899718
X-GitHub-Login: ali-abrar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -28,9 +26,12 @@ let
> [...]
> -    inherit (self) mkDerivation;
> -  in {
> +  f = (self: lib.packagesFromDirectoryRecursive {
> +    callPackage = self.callPackage;
> +    directory = ./pkgs;
> +  } // (let inherit (self) mkDerivation; in {
> +
> +  inherit defaultMakeFlags fetchNetBSD netbsdSetupHook;

done
