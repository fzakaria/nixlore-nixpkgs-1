From: "aadcg" <aadcg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: Increase default heap size to 3GB.
Date: Fri, 22 Mar 2024 15:47:09 +0000
Message-ID: <298034.rc1535800876@nixpkgs.nixlore.dev>
In-Reply-To: <298034.rc1535578269@nixpkgs.nixlore.dev>
References: <298034@nixpkgs.nixlore.dev> <298034.rc1535578269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298034#discussion_r1535800876
X-GitHub-Login: aadcg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
> @@ -173,6 +173,7 @@ stdenv.mkDerivation (self: rec {
>  
>    buildArgs = [
>      "--prefix=$out"
> +    "--dynamic-space-size=3072"

1. The goal is to increase the default heap size when `sbcl` is launched, which defaults to 1GB. Given today's machines, it is an unfit default. Note that on Guix it also defaults to 3GB.

2. The suggestion makes little sense since `sbcl` can be started via `sbcl --dynamic-space-size <megabytes>`. In other words, `sbcl` is already flexible enough in that regard.
