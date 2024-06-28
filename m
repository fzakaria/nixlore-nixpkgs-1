From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] batik: refactor, modernize
Date: Fri, 28 Jun 2024 08:44:29 +0000
Message-ID: <323099.rc1658367817@nixpkgs.nixlore.dev>
In-Reply-To: <323099.rc1658303824@nixpkgs.nixlore.dev>
References: <323099@nixpkgs.nixlore.dev> <323099.rc1658303824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323099#discussion_r1658367817
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/batik/package.nix b/pkgs/by-name/ba/batik/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share/java
> +    cp *.jar lib/*.jar $out/share/java
> +    chmod +x $out/share/java/*.jar
> +    classpath="$(find $out/share/java -name '*.jar' -printf '${rhino}/share/java/js.jar:%h/%f')"
> +    for appName in rasterizer slideshow squiggle svgpp ttf2svg; do
> +      makeWrapper ${jre}/bin/java $out/bin/batik-$appName \

Done, I love the `lib.getExe` pattern :)
