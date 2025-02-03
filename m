From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] affine: 0.18.1 -> 0.19.6
Date: Mon, 03 Feb 2025 17:38:59 +0000
Message-ID: <376156.rc1939781643@nixpkgs.nixlore.dev>
In-Reply-To: <376156.rc1939754234@nixpkgs.nixlore.dev>
References: <376156@nixpkgs.nixlore.dev> <376156.rc1939754234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376156#discussion_r1939781643
X-GitHub-Login: xiaoxiangmoe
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

I have considered this approach before, but I gave up in order to keep nix code consistent with the [js code](https://github.com/toeverything/AFFiNE/blob/3834699c6851ce2666e50047668b8ec6a3ea8f39/packages/frontend/apps/electron/scripts/make-env.ts#L19-L20).

So the current nix code is
```nix
productName = if buildType != "stable" then "AFFiNE-${buildType}" else "AFFiNE";
```
