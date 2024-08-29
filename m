From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] installShellFiles: rework and add installBin function
Date: Thu, 29 Aug 2024 01:30:49 +0000
Message-ID: <332612.rc1735456490@nixpkgs.nixlore.dev>
In-Reply-To: <332612.rc1735445299@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev> <332612.rc1735445299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612#discussion_r1735456490
X-GitHub-Login: philiptaron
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

Good to know! There is likely need then for a simple non-recursive variant for these flat use cases.
