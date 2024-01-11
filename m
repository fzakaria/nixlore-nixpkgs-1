From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: add java bindings
Date: Thu, 11 Jan 2024 13:32:58 +0000
Message-ID: <280279.rc1448873051@nixpkgs.nixlore.dev>
In-Reply-To: <280279.patch.370afc7cced5@nixpkgs.nixlore.dev>
References: <280279@nixpkgs.nixlore.dev> <280279.patch.370afc7cced5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280279#discussion_r1448873051
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/tests.nix b/pkgs/development/libraries/gdal/tests.nix
> @@ -1,44 +1,57 @@
> [...]
> +  import org.gdal.gdal.gdal;
> +  class Main {
> +    public static void main(String[] args) {
> +      gdal.AllRegister();
> +    }
> +  }
> +  EOF
> +  java -Djava.library.path=${gdal}/lib/ -cp ${gdal}/share/java/gdal-${version}.jar main.java

This is based roughly on https://gdal.org/api/java/index.html#how-to-use-the-bindings
