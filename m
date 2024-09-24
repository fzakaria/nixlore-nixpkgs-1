From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmt: fix build
Date: Tue, 24 Sep 2024 15:17:30 +0000
Message-ID: <343919.rc1773574532@nixpkgs.nixlore.dev>
In-Reply-To: <343919.rc1773556399@nixpkgs.nixlore.dev>
References: <343919@nixpkgs.nixlore.dev> <343919.rc1773556399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343919#discussion_r1773574532
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gm/gmt/package.nix b/pkgs/by-name/gm/gmt/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +  env = {
> +    NIX_LDFLAGS = "-lxml2 -L${lib.getLib (libxml2.override { enableHttp = true; })}/lib";
> +    NIX_CFLAGS_COMPILE =
> +      lib.optionalString stdenv.cc.isClang "-Wno-implicit-function-declaration "
> +      + lib.optionalString (
> +        stdenv.isDarwin && lib.versionOlder darwin.apple_sdk.MacOSX-SDK.version "13.3"
> +      ) "-D__LAPACK_int=int";

Note that `overrideSDK` won’t be supported for newer SDKs in the rework and `darwin.apple_sdk` will be a temporary compatibility shim, so this is going to be `false` forever. The correct thing to do will be to just add `apple-sdk_13` to `buildInputs` once the rework is merged.
