From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disnix-web-service: rename from DisnixWebService
Date: Sun, 27 Oct 2024 20:20:43 +0000
Message-ID: <320264.rc1818175117@nixpkgs.nixlore.dev>
In-Reply-To: <320264.patch.46a43b3dc448@nixpkgs.nixlore.dev>
References: <320264@nixpkgs.nixlore.dev> <320264.patch.46a43b3dc448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320264#discussion_r1818175117
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/disnix-web-service/package.nix b/pkgs/by-name/di/disnix-web-service/package.nix
> @@ -37,9 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      xmlstarlet ed -L -a "//jar|//war" -t attr -n "modificationtime" -v "0" build.xml
> 
> -    sed -i -e "s|#JAVA_HOME=|JAVA_HOME=${jdk}|" \
> -       -e "s|#AXIS2_LIB=|AXIS2_LIB=${axis2}/lib|" \
> -        scripts/disnix-soap-client
> +    substituteInPlace scripts/disnix-soap-client \
> +      --replace-fail "#JAVA_HOME=" ${lib.escapeShellArg "JAVA_HOME=${jdk}"} \
> +      --replace-fail "#AXIS2_LIB=" ${lib.escapeShellArg "AXIS2_LIB=${finalAttrs.env.AXIS2_LIB}"}

As this value is passed to the builder using `env` we can just let Bash do the expansion for us.

```suggestion
      --replace-fail "#AXIS2_LIB=" "AXIS2_LIB=$AXIS2_LIB"
```
