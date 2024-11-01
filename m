From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.warp: fix tests on darwin with sandbox
Date: Fri, 01 Nov 2024 11:40:58 +0000
Message-ID: <352778.rc1825728251@nixpkgs.nixlore.dev>
In-Reply-To: <352778.patch.d2b766c1b10f@nixpkgs.nixlore.dev>
References: <352778@nixpkgs.nixlore.dev> <352778.patch.d2b766c1b10f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352778#discussion_r1825728251
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -331,6 +331,10 @@ self: super: ({
>    # Tests fail on macOS https://github.com/mrkkrp/zip/issues/112
>    zip = dontCheck super.zip;
>  
> +  snap = super.snap.overrideAttrs (drv: {

That's snap, not warp?
