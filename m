From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskellPackages.jsaddle-hello: fix on darwin
Date: Wed, 12 Jun 2024 22:53:59 +0000
Message-ID: <316277.rc1637208938@nixpkgs.nixlore.dev>
In-Reply-To: <316277.patch.217b9709e6c5@nixpkgs.nixlore.dev>
References: <316277@nixpkgs.nixlore.dev> <316277.patch.217b9709e6c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316277#discussion_r1637208938
X-GitHub-Login: sternenseemann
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

How did you hit this? Seems like building `warp` hasn't been a problem so far.
