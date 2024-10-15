From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdal: fix darwin build
Date: Tue, 15 Oct 2024 04:58:08 +0000
Message-ID: <348370.rc1800456991@nixpkgs.nixlore.dev>
In-Reply-To: <348370.patch.cc0f98cca793@nixpkgs.nixlore.dev>
References: <348370@nixpkgs.nixlore.dev> <348370.patch.cc0f98cca793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348370#discussion_r1800456991
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/heimdal.nix b/pkgs/development/libraries/kerberos/heimdal.nix
> @@ -134,6 +143,13 @@ stdenv.mkDerivation {
>      export USER=nix-builder
>    '';
>  
> +  postConfigure = ''
> +    # Make build system include db_185.h where db.h v1 is expected
> +    # Note: since ./configure doesn't allow to set the macro via a CLI flag, we
> +    # have to edit config.h directly
> +    echo "#define HAVE_DB_185_H 1" >> include/config.h

this seems odd to say the least. linux and darwin are using the same db package and have the same db headers i believe.  linux doesn't define this, nor does it define `HAVE_DB_H` but somehow it builds? both linux and darwin are defining `HAVE_DBHEADER`.

i don't have really any insight into why linux is building and darwin failing but haven't looked too hard other than setting up some nix-shells and running
```
for x in unpackPhase patchPhase  $preConfigurePhases configurePhase; do runPhase $x; done
```
and looking around.
