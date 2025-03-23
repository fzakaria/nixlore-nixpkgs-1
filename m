From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/build-nixos-manual: run on aarch64-linux too and upload the result
Date: Sun, 23 Mar 2025 12:00:45 +0000
Message-ID: <391928.rc2009093889@nixpkgs.nixlore.dev>
In-Reply-To: <391928.patch.0c2d6b0b38a9@nixpkgs.nixlore.dev>
References: <391928@nixpkgs.nixlore.dev> <391928.patch.0c2d6b0b38a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391928#discussion_r2009093889
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/manual-nixos-v2.yml b/.github/workflows/manual-nixos-v2.yml
> @@ -34,7 +34,17 @@ jobs:
> [...]
> -        run: NIX_PATH=nixpkgs=$(pwd) nix-build --option restrict-eval true nixos/release.nix -A manual.x86_64-linux
> +        run: |
> +          export NIX_PATH=nixpkgs=$(pwd)
> +          nix-build --option restrict-eval true nixos/release.nix -A manual.x86_64-linux -o result-x86_64-linux
> +          nix-build --option restrict-eval true nixos/release.nix -A manual.aarch64-linux -o result-aarch64-linux
> +
> +      - name: Upload NixOS manual
> +        uses: actions/upload-artifact@3850ca5b6c832f17a0f754f6293181ebbf4e161d # v3.2.5

v3.2.5 doesn't exist for me. Eval is currently using this:

```
actions/upload-artifact@4cec3d8aa04e39d1a68397de0c4cd6fb9dce8ec1 # v4.6.1
```

I just tried this in my fork and the action just failed with:

```
Error: An action could not be found at the URI 'https://api.github.com/repos/actions/upload-artifact/tarball/3850ca5b6c832f17a0f754f6293181ebbf4e161d' 
```
