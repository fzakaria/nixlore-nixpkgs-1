From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: build webapp from source
Date: Sat, 04 Jan 2025 02:29:18 +0000
Message-ID: <370450.rc1902269955@nixpkgs.nixlore.dev>
In-Reply-To: <370450.rc1902115539@nixpkgs.nixlore.dev>
References: <370450@nixpkgs.nixlore.dev> <370450.rc1902115539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370450#discussion_r1902269955
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
> @@ -32,14 +34,54 @@ buildGoModule rec {
> [...]
> +  webapp = buildNpmPackage rec {
> +    pname = "mattermost-webapp";
> +    inherit version src;
> +
> +    sourceRoot = "${src.name}/webapp";
> +
> +    # Fix build dependency conflicts
> +    patchedPackageJSON = runCommand "package.json" { } ''

> Here is my cleaned-up attempt, rebased on this branch...

I've encountered two issues while building and updating the package on this branch:

1. Source hash mismatch when running `nix-build -A mattermost`:
```
error: hash mismatch in fixed-output derivation '/nix/store/yh76bd49nd37y7czgn5ljkrl2s073xng-source.drv':
         specified: sha256-qn3bs3RtKTh/FMMc53dstVUyIrRwB/WD3skfcqqCTxM=
            got:    sha256-GbfuotNxHtThKLSFq7qNu3zpF9UGBSL1fRHZlwghrhs=
error: 1 dependencies of derivation '/nix/store/k7j72sdm541zlchxaj17zl0gh4ai1zcv-mattermost-9.11.6.drv' failed to build
```
2. Running `nix-update mattermost` defaults to version 10.1.6 ESR

How did you build and test this?
