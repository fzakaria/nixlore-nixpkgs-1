From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harminv: fix wrong hash (copy of libgdsii)
Date: Fri, 14 Jun 2024 13:32:41 +0000
Message-ID: <319801.rc1639837828@nixpkgs.nixlore.dev>
In-Reply-To: <319801.rc1639791034@nixpkgs.nixlore.dev>
References: <319801@nixpkgs.nixlore.dev> <319801.rc1639791034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319801#discussion_r1639837828
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/harminv/default.nix b/pkgs/development/libraries/science/chemistry/harminv/default.nix
> @@ -30,7 +30,10 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ blas lapack ];
>  
> -  configureFlags = [ "--enable-shared" ];
> +  configureFlags = [
> +    "--enable-shared"
> +    "--enable-maintainer-mode"

Yeah, it's not necessary. For a dist phase it puts some copyright files in the tarball. I can disable it again.
