From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlline: init at 1.12
Date: Thu, 05 Dec 2024 07:40:37 +0000
Message-ID: <359236.rc1870828602@nixpkgs.nixlore.dev>
In-Reply-To: <359236.patch.abe6f1d91b14@nixpkgs.nixlore.dev>
References: <359236@nixpkgs.nixlore.dev> <359236.patch.abe6f1d91b14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359236#discussion_r1870828602
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlline/package.nix b/pkgs/by-name/sq/sqlline/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  buildOffline = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/share/java $out/bin
> +    cp target/sqlline-${version}-jar-with-dependencies.jar $out/share/java/sqlline-${version}.jar
> +    makeWrapper ${jre}/bin/java $out/bin/sqlline \
> +      --add-flags "-jar $out/share/java/sqlline-${version}.jar"

```suggestion
    runHook preInstall
    mkdir -p $out/share/java $out/bin
    cp target/sqlline-${version}-jar-with-dependencies.jar $out/share/java/sqlline-${version}.jar
    makeWrapper ${jre}/bin/java $out/bin/sqlline \
      --add-flags "-jar $out/share/java/sqlline-${version}.jar"
    runHook postInstall
```
