From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: Increase default heap size to 3GB.
Date: Fri, 22 Mar 2024 16:39:29 +0000
Message-ID: <298034.rc1535871893@nixpkgs.nixlore.dev>
In-Reply-To: <298034.rc1535578269@nixpkgs.nixlore.dev>
References: <298034@nixpkgs.nixlore.dev> <298034.rc1535578269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298034#discussion_r1535871893
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
> @@ -173,6 +173,7 @@ stdenv.mkDerivation (self: rec {
>  
>    buildArgs = [
>      "--prefix=$out"
> +    "--dynamic-space-size=3072"

It depends on how many SBCL's you want to launch at the same time (and is it nicer or not to skip the extra argument), so I'd say that if we want to override a default without a clear justification for an exact number, we should make it configurable.
