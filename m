From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bundletool: moved to by-name and modernized derivation
Date: Fri, 04 Oct 2024 15:02:44 +0000
Message-ID: <346159.rc1787855465@nixpkgs.nixlore.dev>
In-Reply-To: <346159.patch.1eec2d3b0c42@nixpkgs.nixlore.dev>
References: <346159@nixpkgs.nixlore.dev> <346159.patch.1eec2d3b0c42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346159#discussion_r1787855465
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bundletool/package.nix b/pkgs/by-name/bu/bundletool/package.nix
> @@ -1,8 +1,17 @@
> [...]
> +}:
>  
> -stdenvNoCC.mkDerivation rec {
> -  pname = "bundletool";
> +let
>    version = "1.17.1";
> +in
> +stdenvNoCC.mkDerivation {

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
