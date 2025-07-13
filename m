From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sope: add missing libpq.so dependency
Date: Sun, 13 Jul 2025 13:09:09 +0000
Message-ID: <424804.rc2203386309@nixpkgs.nixlore.dev>
In-Reply-To: <424804.patch.ba671a0c0803@nixpkgs.nixlore.dev>
References: <424804@nixpkgs.nixlore.dev> <424804.patch.ba671a0c0803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424804#discussion_r2203386309
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sope/package.nix b/pkgs/by-name/so/sope/package.nix
> @@ -68,6 +68,10 @@ clangStdenv.mkDerivation rec {
>    postInstall = ''
>      mkdir -p $out/share/GNUstep/Makefiles
>      find /build/Makefiles -mindepth 1 -maxdepth 1 -not -type l -exec cp -r '{}' $out/share/GNUstep/Makefiles \;
> +
> +    patchelf $out/lib/GNUstep/GDLAdaptors-*/PostgreSQL.gdladaptor/PostgreSQL \
> +      --add-needed libpq.so \
> +      --add-rpath ${lib.makeLibraryPath [ libpq ]}
>    '';

Browsing in the source code a bit seems like they make use of `pg_config`. Instead of hacking the rpath here, you might just need to add `libpq.pg_config` to `nativeBuildInputs`.
