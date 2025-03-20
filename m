From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet-sdk_10: update and related fixes
Date: Thu, 20 Mar 2025 18:46:35 +0000
Message-ID: <391557.rc2006251881@nixpkgs.nixlore.dev>
In-Reply-To: <391557.rc2005562355@nixpkgs.nixlore.dev>
References: <391557@nixpkgs.nixlore.dev> <391557.rc2005562355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391557#discussion_r2006251881
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
> @@ -156,7 +156,8 @@ stdenv.mkDerivation rec {
>    postPatch =
>      ''
>        # set the sdk version in global.json to match the bootstrap sdk
> -      jq '(.tools.dotnet=$dotnet)' global.json --arg dotnet "$(${bootstrapSdk}/bin/dotnet --version)" > global.json~
> +      sdk_version=$(HOME= ${bootstrapSdk}/bin/dotnet --version)

I ended up using a temporary directory for this, because `HOME=` just makes it fall back to using `/etc/passwd`, which doesn't work in the darwin sandbox.
