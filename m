From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: allow functional declaration within withPackages
Date: Mon, 30 Oct 2023 21:47:18 +0000
Message-ID: <264292.rc1376836419@nixpkgs.nixlore.dev>
In-Reply-To: <264292.patch.fe4c776ae9c4@nixpkgs.nixlore.dev>
References: <264292@nixpkgs.nixlore.dev> <264292.patch.fe4c776ae9c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264292#discussion_r1376836419
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -191,6 +193,9 @@ stdenv.mkDerivation (finalAttrs: rec {
>    passthru = {
>      inherit python;
>  
> +    pythonPackages = python310Packages;
> +    withPackages = f: let packages = f python310Packages; in buildEnv.override { blender = finalAttrs.finalPackage; extraModules = packages; };

```suggestion
    withPackages = f: let packages = f pythonPackages; in buildEnv.override { blender = finalAttrs.finalPackage; extraModules = packages; };
```
