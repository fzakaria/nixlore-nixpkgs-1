From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Expose some additional nixosModules
Date: Fri, 17 May 2024 15:02:13 +0000
Message-ID: <261660.rc1605152152@nixpkgs.nixlore.dev>
In-Reply-To: <261660.patch.a9aec83148d3@nixpkgs.nixlore.dev>
References: <261660@nixpkgs.nixlore.dev> <261660.patch.a9aec83148d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261660#discussion_r1605152152
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -56,6 +56,9 @@
>        legacyPackages = forAllSystems (system: import ./. { inherit system; });
>  
>        nixosModules = {
> +        assertions = ./nixos/modules/misc/assertions.nix;
> +        lib = ./nixos/modules/misc/lib.nix;
> +        meta = ./nixos/modules/misc/meta.nix;

"Meta" is not a suitable scope for a module. This file has `meta.buildDocsInSandbox`, `meta.doc` and `meta.maintainers`. It should probably be split into `meta/docs.nix` and `meta/maintainers.nix`, at least, but even then, those modules aren't usable on their own either.
