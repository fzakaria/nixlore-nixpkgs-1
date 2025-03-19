From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.conduit[-mpi]: init at 0.9.3
Date: Wed, 19 Mar 2025 23:13:04 +0000
Message-ID: <391333.rc2004456356@nixpkgs.nixlore.dev>
In-Reply-To: <391333.patch.0d2317831379@nixpkgs.nixlore.dev>
References: <391333@nixpkgs.nixlore.dev> <391333.patch.0d2317831379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391333#discussion_r2004456356
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conduit/package.nix b/pkgs/by-name/co/conduit/package.nix
> @@ -50,6 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
>    passthru = {
>      tests = {
>        withMpi = conduit.override { mpiSupport = true; };
> +      pythonModule = python3Packages.conduit;
> +      pythonModuleWithMpi = python3Packages.conduit.override { mpiSupport = true; };

```suggestion
      pythonModuleWithMpi = python3Packages.conduit-mpi;
```
