From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.{nix_2_28,nix_2_26}: switch simplified meson build
Date: Wed, 26 Mar 2025 21:57:46 +0000
Message-ID: <393509.rc2015053477@nixpkgs.nixlore.dev>
In-Reply-To: <393509.patch.abd52dd8723a@nixpkgs.nixlore.dev>
References: <393509@nixpkgs.nixlore.dev> <393509.patch.abd52dd8723a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393509#discussion_r2015053477
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common-meson.nix b/pkgs/tools/package-management/nix/common-meson.nix
> @@ -0,0 +1,286 @@
> [...]
> +  # passthru tests
> +  pkgsi686Linux,
> +  pkgsStatic,
> +  runCommand,
> +  pkgs,
> +}:
> +let
> +  self = stdenv.mkDerivation {

I believe it's better to use `finalAttrs.finalPackage` rather than a let-bound `self`, isn't it?
```suggestion
stdenv.mkDerivation (finalAttrs: {
```
