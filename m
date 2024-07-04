From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: do not confuse isStatic with hasSharedLibraries
Date: Thu, 04 Jul 2024 09:03:11 +0000
Message-ID: <324058.rc1665386544@nixpkgs.nixlore.dev>
In-Reply-To: <324058.patch.67022339c923@nixpkgs.nixlore.dev>
References: <324058@nixpkgs.nixlore.dev> <324058.patch.67022339c923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324058#discussion_r1665386544
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -269,14 +274,15 @@ let
> [...]
> +    # Currently uses Musl on Linux.
>      pkgsStatic = nixpkgsFun ({
>        overlays = [ (self': super': {
>          pkgsStatic = super';
>        })] ++ overlays;
>        crossSystem = {
>          isStatic = true;
> +        hasSharedLibraries = false;

Does dlopen not work in pkgsStatic?  IIRC, we can build shared objects for aarch64, but not x86_64, or something like that.
