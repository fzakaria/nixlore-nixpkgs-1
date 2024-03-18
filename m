From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Package] Added DITA-OT Package
Date: Mon, 18 Mar 2024 20:42:45 +0000
Message-ID: <295432.rc1529248867@nixpkgs.nixlore.dev>
In-Reply-To: <295432.r1944153811@nixpkgs.nixlore.dev>
References: <295432@nixpkgs.nixlore.dev> <295432.r1944153811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295432#discussion_r1529248867
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dita-ot/package.nix b/pkgs/by-name/di/dita-ot/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +, bash
> +, jdk17
> +, nix
> +, coreutils
> +, lib
> +}:
> +
> +stdenv.mkDerivation rec {

Could use `finalAttrs` here instead of `rec`:

```suggestion
stdenv.mkDerivation (finalAttrs: {
```

This means you need to change `version` below to `finalAttrs.version`. [Relevant manual section](https://nixos.org/manual/nixpkgs/stable/#mkderivation-recursive-attributes).
