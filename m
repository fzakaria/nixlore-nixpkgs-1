From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3proxy: init
Date: Thu, 22 Feb 2024 20:16:07 +0000
Message-ID: <267421.rc1499887594@nixpkgs.nixlore.dev>
In-Reply-To: <267421.patch.6add9650436e@nixpkgs.nixlore.dev>
References: <267421@nixpkgs.nixlore.dev> <267421.patch.6add9650436e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267421#discussion_r1499887594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s3/s3proxy/package.nix b/pkgs/by-name/s3/s3proxy/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share/${pname}
> +    install -Dm644 target/${pname}-${version}-jar-with-dependencies.jar $out/share/${pname}
> +
> +    makeWrapper ${jre}/bin/java $out/bin/${pname} \
> +      --add-flags "-jar $out/share/${pname}/${pname}-${version}-jar-with-dependencies.jar"

```suggestion
    install -dDm644 target/s3proxy-${version}-jar-with-dependencies.jar $out/share/s3proxy

    makeWrapper ${jre}/bin/java $out/bin/s3proxy \
      --add-flags "-jar $out/share/s3proxy/s3proxy-${version}-jar-with-dependencies.jar"
```
using panme so much is an anti pattern
