From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace substituteAll with replaceVars (#1)
Date: Sun, 15 Dec 2024 21:53:51 +0000
Message-ID: <365440.rc1885895753@nixpkgs.nixlore.dev>
In-Reply-To: <365440.patch.ebd18cf115cc@nixpkgs.nixlore.dev>
References: <365440@nixpkgs.nixlore.dev> <365440.patch.ebd18cf115cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365440#discussion_r1885895753
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qvge/default.nix b/pkgs/applications/graphics/qvge/default.nix
> @@ -24,8 +24,7 @@ stdenv.mkDerivation rec {
>    sourceRoot = "${src.name}/src";
>  
>    patches = (
> -    substituteAll {
> -      src = ./set-graphviz-path.patch;
> +    replaceVars ./set-graphviz-path.patch {
>        inherit graphviz;
>      }

I didn't know that `patches` accepted a single derivation, rather than a list.
