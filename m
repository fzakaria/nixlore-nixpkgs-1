From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: do not confuse isStatic with hasSharedLibraries
Date: Thu, 04 Jul 2024 10:00:26 +0000
Message-ID: <324058.rc1665469101@nixpkgs.nixlore.dev>
In-Reply-To: <324058.rc1665386544@nixpkgs.nixlore.dev>
References: <324058@nixpkgs.nixlore.dev> <324058.rc1665386544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324058#discussion_r1665469101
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

I don't think that would make sense, because every environment has static libraries, including the default ones.
