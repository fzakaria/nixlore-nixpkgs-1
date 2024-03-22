From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: Increase default heap size to 3GB.
Date: Fri, 22 Mar 2024 19:45:02 +0000
Message-ID: <298034.rc1536113556@nixpkgs.nixlore.dev>
In-Reply-To: <298034.rc1535578269@nixpkgs.nixlore.dev>
References: <298034@nixpkgs.nixlore.dev> <298034.rc1535578269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298034#discussion_r1536113556
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
> @@ -173,6 +173,7 @@ stdenv.mkDerivation (self: rec {
>  
>    buildArgs = [
>      "--prefix=$out"
> +    "--dynamic-space-size=3072"

> 1. The goal is to increase the default heap size when `sbcl` is launched, which defaults to 1GB. Given today's machines, it is an unfit default. Note that on Guix it also defaults to 3GB.
>

I do not like the idea of changing defaults, but I find it acceptable here.

>     2. The suggestion makes little sense since `sbcl` can be started via `sbcl --dynamic-space-size <megabytes>`. In other words, `sbcl` is already flexible enough in that regard.

Not OK.
The argument "the user can set it by itself" can be used against your own PR.
In other words, your PR makes as little sense as my suggestion.

If your next argument will be  "almost everyone sets it at 3GB, so let's do it ourselves", then the same can be said about some niche examples like "in my rig of machine learning we can set this to 64GB": the niche user can tweak an argument instead of overriding the code.
