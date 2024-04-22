From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: move packages into their own modules
Date: Mon, 22 Apr 2024 01:23:45 +0000
Message-ID: <305864.rc1574009203@nixpkgs.nixlore.dev>
In-Reply-To: <305864.rc1573999537@nixpkgs.nixlore.dev>
References: <305864@nixpkgs.nixlore.dev> <305864.rc1573999537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305864#discussion_r1574009203
X-GitHub-Login: Ericson2314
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

Also now that we basically have all-new and shorter content within this `{....}` we should indent two more spaces to fix the indentation that was broken :).
