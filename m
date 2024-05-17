From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Expose some additional nixosModules
Date: Fri, 17 May 2024 14:55:19 +0000
Message-ID: <261660.rc1605143912@nixpkgs.nixlore.dev>
In-Reply-To: <261660.patch.a9aec83148d3@nixpkgs.nixlore.dev>
References: <261660@nixpkgs.nixlore.dev> <261660.patch.a9aec83148d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261660#discussion_r1605143912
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

This has only half of the logic, so I'm surprised that other projects use it.
Maybe https://github.com/NixOS/nixpkgs/pull/207187 is worth revisiting.

It's not a NixOS module if it's supposed to be used in other projects, so it should be moved to `modules.generic`. (See also https://github.com/NixOS/nix/issues/6257)
