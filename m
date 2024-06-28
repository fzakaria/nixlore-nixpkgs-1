From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] batik: refactor, modernize
Date: Fri, 28 Jun 2024 07:20:01 +0000
Message-ID: <323099.rc1658270901@nixpkgs.nixlore.dev>
In-Reply-To: <323099.patch.82b74001f064@nixpkgs.nixlore.dev>
References: <323099@nixpkgs.nixlore.dev> <323099.patch.82b74001f064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323099#discussion_r1658270901
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/batik/package.nix b/pkgs/by-name/ba/batik/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share/java
> +    cp *.jar lib/*.jar $out/share/java
> +    chmod +x $out/share/java/*.jar
> +    classpath="$(find $out/share/java -name '*.jar' -printf '${rhino}/share/java/js.jar:%h/%f')"
> +    for appName in rasterizer slideshow squiggle svgpp ttf2svg; do
> +      makeWrapper ${jre}/bin/java $out/bin/batik-$appName \
> +        --add-flags "-jar $out/share/java/batik-all-${version}.jar" \

```suggestion
        --add-flags "-jar $out/share/java/batik-all-${finalAttrs.version}.jar" \
```
