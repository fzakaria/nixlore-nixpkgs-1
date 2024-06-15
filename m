From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] treewide: replace name with pname
Date: Sat, 15 Jun 2024 07:45:06 +0000
Message-ID: <315183.rc1640864264@nixpkgs.nixlore.dev>
In-Reply-To: <315183.patch.f0e775ee8beb@nixpkgs.nixlore.dev>
References: <315183@nixpkgs.nixlore.dev> <315183.patch.f0e775ee8beb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315183#discussion_r1640864264
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/kamilalisp/default.nix b/pkgs/development/interpreters/kamilalisp/default.nix
> @@ -20,9 +20,9 @@ stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      mkdir -pv $out/share/java $out/bin
> -    cp ${src} $out/share/java/${name}-${version}.jar
> +    cp ${src} $out/share/java/${pname}-${version}.jar
>      makeWrapper ${jre}/bin/java $out/bin/kamilalisp \
> -      --add-flags "-jar $out/share/java/${name}-${version}.jar" \
> +      --add-flags "-jar $out/share/java/${pname}-${version}.jar" \

```suggestion
      --add-flags "-jar $out/share/java/kamilalisp-${version}.jar" \
```
