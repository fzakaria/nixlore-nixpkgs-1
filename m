From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disnix-web-service: rename from DisnixWebService
Date: Sun, 27 Oct 2024 18:52:26 +0000
Message-ID: <320264.rc1818159858@nixpkgs.nixlore.dev>
In-Reply-To: <320264.patch.46a43b3dc448@nixpkgs.nixlore.dev>
References: <320264@nixpkgs.nixlore.dev> <320264.patch.46a43b3dc448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320264#discussion_r1818159858
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/disnix-web-service/package.nix b/pkgs/by-name/di/disnix-web-service/package.nix
> @@ -38,8 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
>      xmlstarlet ed -L -a "//jar|//war" -t attr -n "modificationtime" -v "0" build.xml
>  
>      sed -i -e "s|#JAVA_HOME=|JAVA_HOME=${jdk}|" \
> -       -e "s|#AXIS2_LIB=|AXIS2_LIB=${axis2}/lib|" \
> -        scripts/disnix-soap-client
> +      -e "s|#AXIS2_LIB=|AXIS2_LIB=${axis2}/lib|" \
> +      scripts/disnix-soap-client

nit: this might be a little more readable:
```bash
sed -i \
  -e "s|#JAVA_HOME=|JAVA_HOME=${jdk}|" \
  -e "s|#AXIS2_LIB=|AXIS2_LIB=${axis2}/lib|" \
  scripts/disnix-soap-client
```
