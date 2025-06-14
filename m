From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] explex, explex-nf: init at 0.0.3
Date: Sat, 14 Jun 2025 13:51:55 +0000
Message-ID: <416376.rc2146949572@nixpkgs.nixlore.dev>
In-Reply-To: <416376.patch.5115c305d38d@nixpkgs.nixlore.dev>
References: <416376@nixpkgs.nixlore.dev> <416376.patch.5115c305d38d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416376#discussion_r2146949572
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/explex-nf/package.nix b/pkgs/by-name/ex/explex-nf/package.nix
> @@ -0,0 +1,30 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchzip,
> +}:
> +stdenvNoCC.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```
We could use `finalAttrs` pattern here.
With fixed point, other attributes are updated recursively when you override the package.

```nix
nix-repl> version = 1
nix-repl> ((stdenv.mkDerivation { pname = "test"; inherit version; passthru.version = version; }).overrideAttrs (_: { version = 2; })).version
1
nix-repl> ((stdenv.mkDerivation (finalAttrs: { pname = "test"; version = 1; passthru.version = finalAttrs.version; })).overrideAttrs (_: { version = 2; })).version   
2
```
