From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harminv: fix wrong hash (copy of libgdsii)
Date: Fri, 14 Jun 2024 12:59:51 +0000
Message-ID: <319801.rc1639791034@nixpkgs.nixlore.dev>
In-Reply-To: <319801.patch.6c4150f15ae3@nixpkgs.nixlore.dev>
References: <319801@nixpkgs.nixlore.dev> <319801.patch.6c4150f15ae3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319801#discussion_r1639791034
X-GitHub-Login: markuskowa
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

What is the motivation for turning on maintainer-mode (Should be mentioned in the commit of PR message).
