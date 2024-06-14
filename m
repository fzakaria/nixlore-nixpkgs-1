From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskellPackages.jsaddle-hello: fix on darwin
Date: Fri, 14 Jun 2024 19:05:44 +0000
Message-ID: <316277.rc1640236168@nixpkgs.nixlore.dev>
In-Reply-To: <316277.rc1637208938@nixpkgs.nixlore.dev>
References: <316277@nixpkgs.nixlore.dev> <316277.rc1637208938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316277#discussion_r1640236168
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -323,6 +323,20 @@ self: super: ({
>    # Tests fail on macOS https://github.com/mrkkrp/zip/issues/112
>    zip = dontCheck super.zip;
>  
> +  warp = super.warp.overrideAttrs (drv: {
> +    __darwinAllowLocalNetworking = true;

This builds for me with `--option sandbox false`, does not build with `relaxed` or `true`.
Test suite just hangs after the `"range requests"` group log and there's no more output:
https://github.com/yesodweb/wai/blob/d50e1184600631a114e3d2ad119abdf0ef08834b/warp/test/ResponseSpec.hs#L106
I suspect this is the first case in the suite that actually performs a network request (apparently in `127.0.0.1` flavor)
