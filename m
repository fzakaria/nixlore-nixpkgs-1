From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace substituteAll with replaceVars (#1)
Date: Sun, 15 Dec 2024 21:53:01 +0000
Message-ID: <365440.rc1885895602@nixpkgs.nixlore.dev>
In-Reply-To: <365440.patch.ebd18cf115cc@nixpkgs.nixlore.dev>
References: <365440@nixpkgs.nixlore.dev> <365440.patch.ebd18cf115cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365440#discussion_r1885895602
X-GitHub-Login: philiptaron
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

I'm sort of surprised that `nixfmt` didn't make all of this one line.
