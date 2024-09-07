From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freenet: fix build, move to pkgs/by-name
Date: Sat, 07 Sep 2024 18:21:51 +0000
Message-ID: <340285.rc1748898340@nixpkgs.nixlore.dev>
In-Reply-To: <340285.patch.975218a784ff@nixpkgs.nixlore.dev>
References: <340285@nixpkgs.nixlore.dev> <340285.patch.975218a784ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340285#discussion_r1748898340
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freenet/package.nix b/pkgs/by-name/fr/freenet/package.nix
> @@ -59,16 +102,21 @@ in stdenv.mkDerivation rec {
> [...]
> -    install -Dm444 build/libs/freenet.jar $out/share/freenet/freenet.jar
> +
> +    install -Dm644 build/libs/freenet.jar $out/share/freenet/freenet.jar
>      ln -s ${freenet_ext} $out/share/freenet/freenet-ext.jar
>      mkdir -p $out/bin
> -    install -Dm555 ${wrapper} $out/bin/freenet
> +    install -Dm755 ${wrapper} $out/bin/freenet
> +    export CLASSPATH=$(find ${mitmCache} -name "*.jar"|grep -v bcprov-jdk15on-1.48.jar|tr $'\n' :):$out/share/freenet/freenet-ext.jar:$out/share/freenet/freenet.jar

```suggestion
    export CLASSPATH="$(find ${mitmCache} -name "*.jar"|grep -v bcprov-jdk15on-1.48.jar|tr $'\n' :):$out/share/freenet/freenet-ext.jar:$out/share/freenet/freenet.jar"
```
