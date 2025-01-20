From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedistar: init at 1.11.0
Date: Mon, 20 Jan 2025 22:56:39 +0000
Message-ID: <366043.rc1922897404@nixpkgs.nixlore.dev>
In-Reply-To: <366043.rc1916958491@nixpkgs.nixlore.dev>
References: <366043@nixpkgs.nixlore.dev> <366043.rc1916958491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366043#discussion_r1922897404
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fedistar/package.nix b/pkgs/by-name/fe/fedistar/package.nix
> @@ -0,0 +1,89 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +
> +  pnpm,

I got a different hash, please try setting it to `""` and generating a new one. (Probably it worked for you because you have the pnpm_9 fedistar-pnpm-deps in your nix store and the hash, so it doesn't re-check the pnpmDeps and uses that.)

```console
┃ error: hash mismatch in fixed-output derivation '/nix/store/d3vkskyxhbijcjwrf9p1ghapb50mfv6p-fedistar-pnpm-deps.drv':
┃         likely URL: (unknown)
┃          specified: sha256-RqTAb01W8/qcQonh44bT7zeeJEuLekfZW66mfT2vYYw=
┃             got:    sha256-oYTF34LkHLHzYyIy70doFT0ynlCDw1Mku+9dVMgNBgY=
```

Other than this, it works with `pnpm_10`, thanks for trying it out :)
