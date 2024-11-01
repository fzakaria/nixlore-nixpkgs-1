From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.warp: fix tests on darwin with sandbox
Date: Fri, 01 Nov 2024 16:34:14 +0000
Message-ID: <352778.rc1826036386@nixpkgs.nixlore.dev>
In-Reply-To: <352778.rc1825728251@nixpkgs.nixlore.dev>
References: <352778@nixpkgs.nixlore.dev> <352778.rc1825728251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352778#discussion_r1826036386
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -331,6 +331,10 @@ self: super: ({
>    # Tests fail on macOS https://github.com/mrkkrp/zip/issues/112
>    zip = dontCheck super.zip;
>  
> +  snap = super.snap.overrideAttrs (drv: {

Derp, botched the commit message. 
Was thinking of warp because I ended up re-testing the sandbox vs tests interaction with it as well.
Fixed
