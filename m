From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: add java bindings
Date: Fri, 12 Jan 2024 09:45:42 +0000
Message-ID: <280279.rc1450147120@nixpkgs.nixlore.dev>
In-Reply-To: <280279.patch.370afc7cced5@nixpkgs.nixlore.dev>
References: <280279@nixpkgs.nixlore.dev> <280279.patch.370afc7cced5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280279#discussion_r1450147120
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/tests.nix b/pkgs/development/libraries/gdal/tests.nix
> @@ -13,6 +13,16 @@ runCommand "${pname}-tests" { meta.timeout = 60; }
> [...]
> +    import org.gdal.gdal.gdal;
> +    class Main {
> +      public static void main(String[] args) {
> +      gdal.AllRegister();
> +      }
> +    }
> +    EOF
> +    ${jdk}/bin/java -Djava.library.path=${gdal}/lib/ -cp ${gdal}/share/java/gdal-${version}.jar main.java

This example is based on https://gdal.org/api/java/index.html#how-to-use-the-bindings.
