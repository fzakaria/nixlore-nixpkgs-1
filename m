From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] affine: 0.18.1 -> 0.19.6
Date: Mon, 03 Feb 2025 17:17:16 +0000
Message-ID: <376156.rc1939754234@nixpkgs.nixlore.dev>
In-Reply-To: <376156.patch.a40c55f88f8e@nixpkgs.nixlore.dev>
References: <376156@nixpkgs.nixlore.dev> <376156.patch.a40c55f88f8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376156#discussion_r1939754234
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/affine/package.nix b/pkgs/by-name/af/affine/package.nix
> @@ -35,212 +36,203 @@ let
> [...]
> -      patchPhase = ''
> -        runHook prePatchPhase
> -
> -        sed -i '/packagerConfig/a \    electronZipDir: process.env.ELECTRON_FORGE_ELECTRON_ZIP_DIR,' packages/frontend/apps/electron/forge.config.mjs
> -
> -        runHook postPatchPhase
> +stdenv.mkDerivation (finalAttrs: {
> +  productName = if buildType == "stable" then "AFFiNE" else "AFFiNE-" + buildType;

```suggestion
  productName = "AFFiNE" + lib.optionalString (buildType != "stable") "-" + buildType;
```
