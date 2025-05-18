From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apple-sdk: Include man pages starting from version 15
Date: Sun, 18 May 2025 20:15:34 +0000
Message-ID: <408480.rc2094616492@nixpkgs.nixlore.dev>
In-Reply-To: <408480.patch.96f3d39315bd@nixpkgs.nixlore.dev>
References: <408480@nixpkgs.nixlore.dev> <408480.patch.96f3d39315bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408480#discussion_r2094616492
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/split-man-pages-output.nix b/pkgs/by-name/ap/apple-sdk/common/split-man-pages-output.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  stdenv,
> +}:
> +
> +self: super: let
> +  # Tricky: fetchSDK cannot be called with boot fetchurl
> +  isBoot = stdenv.name != "bootstrap-stage0-stdenv-darwin";

Not sure if this is the right solution. `fetchSDK` cannot be called with boot fetchurl. Normally this never happens, but if we try to evaluate it (triggered by `src.passthru.includeMan`) during bootstrap it fails:

```
       >        error: function 'anonymous lambda' called with unexpected argument 'version'
       >        at /nix/store/d2mfmgvy694mn1fy52wpzsr4lyksij4k-source/pkgs/build-support/fetchurl/boot.nix:7:1:
       >             6|
       >             7| {
       >              | ^
       >             8|   url ? builtins.head urls,
```

Edit: Oops, made a mistake in the condition. This is trickier than what I expected.
