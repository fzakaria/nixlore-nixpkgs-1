From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maptool: fix JS (extract application JARs from package)
Date: Mon, 30 Oct 2023 23:36:45 +0000
Message-ID: <262650.rc1376903820@nixpkgs.nixlore.dev>
In-Reply-To: <262650.rc1376264504@nixpkgs.nixlore.dev>
References: <262650@nixpkgs.nixlore.dev> <262650.rc1376264504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262650#discussion_r1376903820
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/maptool/default.nix b/pkgs/games/maptool/default.nix
> @@ -76,6 +73,7 @@ stdenvNoCC.mkDerivation {
>    inherit pname version src meta;
>  
>    dontUnpack = true;
> +  dontConfigure = true;
>    dontBuild = true;
>    dontWrapGApps = true;

`dontUnpack` fails the build if omitted, because the source file is detected as an archive but the default builder can't unpack it.

`dontWrapGApps` keeps an unnecessary wrapper layer from being added; when we make our own wrapper, we include the `gappsWrapperArgs` there.

`dontConfigure` and `dontBuild` keep the builder from printing
```
configuring
no configure script, doing nothing
building
no Makefile or custom buildPhase, doing nothing
```
which is just unhelpful noise. The construction of this package is such that it'd be nonsensical to hook or override the configure or build phases; there is no upside to including them.
