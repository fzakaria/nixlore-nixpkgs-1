From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace substituteAll with replaceVars (#1)
Date: Mon, 16 Dec 2024 07:41:26 +0000
Message-ID: <365440.rc1886313802@nixpkgs.nixlore.dev>
In-Reply-To: <365440.rc1885895602@nixpkgs.nixlore.dev>
References: <365440@nixpkgs.nixlore.dev> <365440.rc1885895602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365440#discussion_r1886313802
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/leocad/default.nix b/pkgs/applications/graphics/leocad/default.nix
> @@ -43,8 +43,7 @@ mkDerivation rec {
>    propagatedBuildInputs = [ povray ];
>  
>    patches = [
> -    (substituteAll {
> -      src = ./povray.patch;
> +    (replaceVars ./povray.patch {
>        inherit povray;
>      })

I ran nixfmt on that file - didn't make any changes. When I put it on one line, it's also fine with that, though. So I guess newer nixfmt has some kind of preference to avoid unnecessary diff in those cases.
