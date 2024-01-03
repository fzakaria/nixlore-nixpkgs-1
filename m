From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jupyter.lib: init
Date: Wed, 03 Jan 2024 23:18:47 +0000
Message-ID: <278315.rc1441081662@nixpkgs.nixlore.dev>
In-Reply-To: <278315.patch.cb1e1c53a279@nixpkgs.nixlore.dev>
References: <278315@nixpkgs.nixlore.dev> <278315.patch.cb1e1c53a279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278315#discussion_r1441081662
X-GitHub-Login: thomasjm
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

I'd expect to have 1 file per kernel. And perhaps not constructing raw Jupyter kernelspecs like this, because then we have to worry about making sure they're all valid. IIRC there is currently some machinery in Nixpkgs for constructing these with some type safety.
