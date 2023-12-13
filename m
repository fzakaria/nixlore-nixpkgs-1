From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdal: 7.8.0 -> 7.8.0-unstable-2023-11-29, large cleanup
Date: Wed, 13 Dec 2023 19:03:25 +0000
Message-ID: <273807.rc1425769992@nixpkgs.nixlore.dev>
In-Reply-To: <273807.patch.fe2a639aa74b@nixpkgs.nixlore.dev>
References: <273807@nixpkgs.nixlore.dev> <273807.patch.fe2a639aa74b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273807#discussion_r1425769992
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/heimdal.nix b/pkgs/development/libraries/kerberos/heimdal.nix
> @@ -1,65 +1,126 @@
> [...]
> -    "--enable-hdb-openldap-module"
> -    "--with-sqlite3=${sqlite.dev}"
> +    "--bindir=${placeholder "out"}/bin"
> +    "--sbindir=${placeholder "out"}/sbin"
> +    "--libexecdir=${placeholder "out"}/libexec/heimdal"
> +    "--mandir=${placeholder "man"}/share/man"
> +    "--infodir=${placeholder "man"}/share/info"
> +    "--includedir=${placeholder "dev"}/include"

Are these actually needed here? I thought these were passed automatically by stdenv (see https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/multiple-outputs.sh#L86)
