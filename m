From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdal: fix darwin build
Date: Mon, 14 Oct 2024 11:39:29 +0000
Message-ID: <348370.rc1799333272@nixpkgs.nixlore.dev>
In-Reply-To: <348370.patch.cc0f98cca793@nixpkgs.nixlore.dev>
References: <348370@nixpkgs.nixlore.dev> <348370.patch.cc0f98cca793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348370#discussion_r1799333272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/heimdal.nix b/pkgs/development/libraries/kerberos/heimdal.nix
> @@ -136,6 +140,10 @@ stdenv.mkDerivation {
>      export USER=nix-builder
>    '';
>  
> +  postConfigure = ''
> +    echo "#define HAVE_DB_185_H 1" >> include/config.h

Would be nice to have a comment why we added this, so that we remember in the future.
