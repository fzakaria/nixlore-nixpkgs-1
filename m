From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlline: init at 1.12
Date: Fri, 06 Dec 2024 07:49:45 +0000
Message-ID: <359236.rc1872742306@nixpkgs.nixlore.dev>
In-Reply-To: <359236.patch.abe6f1d91b14@nixpkgs.nixlore.dev>
References: <359236@nixpkgs.nixlore.dev> <359236.patch.abe6f1d91b14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359236#discussion_r1872742306
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlline/package.nix b/pkgs/by-name/sq/sqlline/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  '';
> +
> +  buildOffline = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/java $out/bin
> +    cp target/sqlline-${version}-jar-with-dependencies.jar $out/share/java/sqlline-${version}.jar

Nit
```suggestion
    mkdir -p $out/bin
    install -D target/sqlline-${version}-jar-with-dependencies.jar $out/share/java/sqlline-${version}.jar
```
