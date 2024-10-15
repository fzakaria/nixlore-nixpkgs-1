From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdal: fix darwin build
Date: Tue, 15 Oct 2024 19:25:00 +0000
Message-ID: <348370.rc1801796169@nixpkgs.nixlore.dev>
In-Reply-To: <348370.rc1799333272@nixpkgs.nixlore.dev>
References: <348370@nixpkgs.nixlore.dev> <348370.rc1799333272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348370#discussion_r1801796169
X-GitHub-Login: booxter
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

I think there's a somewhat better way to fix it; we can patch their autoconf files to define this macro. I will send an update and post a fix for upstream.
