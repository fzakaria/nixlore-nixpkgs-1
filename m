From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jupyter.lib: init
Date: Fri, 05 Jan 2024 16:04:17 +0000
Message-ID: <278315.rc1443050009@nixpkgs.nixlore.dev>
In-Reply-To: <278315.rc1441081662@nixpkgs.nixlore.dev>
References: <278315@nixpkgs.nixlore.dev> <278315.rc1441081662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278315#discussion_r1443050009
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter/lib.nix b/pkgs/applications/editors/jupyter/lib.nix
> @@ -0,0 +1,81 @@
> [...]
> +      Example:
> +        let ghcEnv = pkgs.haskellPackages.ghcWithPackages (p: [ p.aeson ]);
> +        in mkKernelFromHaskellEnv ghcEnv;
> +
> +      Type:
> +        mkKernelFromHaskellEnv :: Derivation -> AttrSet
> +  */
> +  mkKernelFromHaskellEnv = ghcEnv:

> I'd expect to have 1 file per kernel

ok 

> And perhaps not constructing raw Jupyter kernelspecs like this, because then we have to worry about making sure they're all valid. IIRC there is currently some machinery in Nixpkgs for constructing these with some type safety.

there is in nixos/modules/services/development/jupyter/./kernel-options.nix. It's possible to use those outside of the module but it's not trivial IMO. It can be added transparently later.
