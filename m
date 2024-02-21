From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: Split tests into separate attributes
Date: Wed, 21 Feb 2024 03:50:07 +0000
Message-ID: <290298.rc1496861690@nixpkgs.nixlore.dev>
In-Reply-To: <290298.patch.de01ad8151b3@nixpkgs.nixlore.dev>
References: <290298@nixpkgs.nixlore.dev> <290298.patch.de01ad8151b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290298#discussion_r1496861690
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -270,8 +271,60 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      import org.gdal.gdal.gdal;
> +      class Main {
> +        public static void main(String[] args) {
> +        gdal.AllRegister();
> +        }
> +      }
> +      EOF
> +      ${jdk}/bin/java -Djava.library.path=${gdal}/lib/ -cp ${gdal}/share/java/gdal-${gdal.version}.jar main.java

```suggestion
      ${lib.getExe jdk} -Djava.library.path=${gdal}/lib/ -cp ${gdal}/share/java/gdal-${gdal.version}.jar main.java
```
