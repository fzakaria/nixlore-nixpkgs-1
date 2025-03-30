From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphhopper: init at 10.2
Date: Sun, 30 Mar 2025 05:27:02 +0000
Message-ID: <394116.rc2020068940@nixpkgs.nixlore.dev>
In-Reply-To: <394116.patch.d79dde0c98d7@nixpkgs.nixlore.dev>
References: <394116@nixpkgs.nixlore.dev> <394116.patch.d79dde0c98d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394116#discussion_r2020068940
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphhopper/package.nix b/pkgs/by-name/gr/graphhopper/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +
> +    ln -s ${mvnDeps}/.m2 $out/lib
> +    cp ./web/target/graphhopper-web-${version}-SNAPSHOT.jar $out/bin/graphhopper-web-${version}-SNAPSHOT.jar
> +
> +    makeWrapper ${jre}/bin/java $out/bin/${pname} \

```suggestion
    makeWrapper ${jre}/bin/java $out/bin/graphhopper \
```
