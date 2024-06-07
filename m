From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Fri, 07 Jun 2024 02:58:02 +0000
Message-ID: <317772.rc1630569831@nixpkgs.nixlore.dev>
In-Reply-To: <317772.rc1630468833@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev> <317772.rc1630468833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#discussion_r1630569831
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-lib.nix b/pkgs/top-level/release-lib.nix
> @@ -33,7 +34,7 @@ let
>      systems
>      ;
>  
> -  pkgs = packageSet (recursiveUpdate { system = "x86_64-linux"; config.allowUnsupportedSystem = true; } nixpkgsArgs);
> +  pkgs = packageSet (recursiveUpdate { inherit system; config.allowUnsupportedSystem = true; } nixpkgsArgs);

```
error:
       … while checking flake output 'checks'

         at /nix/store/k4bwf1ilnd60pv7vz294ghgrzmazm1am-source/flake.nix:47:7:

           46|
           47|       checks = forAllSystems (system: {
             |       ^
           48|         inherit (jobs.${system}) tarball;

       … while checking the derivation 'checks.x86_64-darwin.nixosSystemAcceptsLib'

         at /nix/store/k4bwf1ilnd60pv7vz294ghgrzmazm1am-source/flake.nix:52:9:

           51|         #       alternatives include: `import` a file, or put a custom library in an option or in `_module.args.<libname>`
           52|         nixosSystemAcceptsLib = (self.lib.nixosSystem {
             |         ^
           53|           pkgs = self.legacyPackages.${system};

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: assertion '(stdenv).isLinux' failed

       at /nix/store/k4bwf1ilnd60pv7vz294ghgrzmazm1am-source/pkgs/os-specific/linux/kernel/generic.nix:87:1:

           86|
           87| assert stdenv.isLinux;
             | ^
           88|
```
