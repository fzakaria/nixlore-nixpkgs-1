From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt-6: use makeScopeWithSplicing properly
Date: Thu, 02 Nov 2023 07:37:35 +0000
Message-ID: <264959.rc1379696774@nixpkgs.nixlore.dev>
In-Reply-To: <264959.patch.4e7437281b8e@nixpkgs.nixlore.dev>
References: <264959@nixpkgs.nixlore.dev> <264959.patch.4e7437281b8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264959#discussion_r1379696774
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
> @@ -174,16 +181,28 @@ let
> [...]
> -  # simple example of how to do that in 5568a4d25ca406809530420996d57e0876ca1a01
> -  baseScope = lib.makeScope newScope addPackages;
>  
> -  bootstrapScope = baseScope.overrideScope'(final: prev: {
> +  baseScope = lib.makeScopeWithSplicing' {
> +    inherit splicePackages newScope;
> +  } {
> +    otherSplices = {

Check how qt5 does it and omit the unnecessary args

Also the commit linked in the commit msg seems wrong
