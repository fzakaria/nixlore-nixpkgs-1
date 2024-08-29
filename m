From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] installShellFiles: rework and add installBin function
Date: Thu, 29 Aug 2024 01:09:23 +0000
Message-ID: <332612.rc1735445299@nixpkgs.nixlore.dev>
In-Reply-To: <332612.patch.56ff39832db9@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev> <332612.patch.56ff39832db9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612#discussion_r1735445299
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installShellFiles/package.nix b/pkgs/by-name/in/installShellFiles/package.nix
> @@ -0,0 +1,16 @@
> [...]
> +# See the header comment in ./setup-hook.sh for example usage.
> +makeSetupHook {
> +  name = "install-shell-files";
> +  passthru = {
> +    tests = lib.packagesFromDirectoryRecursive {
> +      inherit callPackage;
> +      directory = ./tests;
> +    };

This is not worth addressing here, but note that this has a minor problem: Due to `packagesFromDirectoryRecursive` recursing for directories, a standard `nix-build -A installShellFiles.tests` wouldn't run any nested ones, because `nix-build` doesn't recurse more than one level. In my experience, recursive attribute sets give rise to various such oddities, which is why I recommend avoiding them. Cc @philiptaron
