From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fop: 2.8 -> 2.10
Date: Wed, 26 Feb 2025 19:47:58 +0000
Message-ID: <348116.rc1972290154@nixpkgs.nixlore.dev>
In-Reply-To: <348116.patch.031bb6a8eb42@nixpkgs.nixlore.dev>
References: <348116@nixpkgs.nixlore.dev> <348116.patch.031bb6a8eb42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348116#discussion_r1972290154
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fop/package.nix b/pkgs/by-name/fo/fop/package.nix
> @@ -1,60 +1,43 @@
> [...]
> -
>    installPhase = ''
>      runHook preInstall
>  
> -    mkdir -p $out/lib $out/share/doc/fop
> -    cp fop/build/*.jar fop/lib/*.jar $out/lib/
> -    cp -r README fop/examples/ $out/share/doc/fop/
> +    install -Dm644 fop*/target/*.jar -t "$out/lib"

Also install the jar files from the source bundle, e.g. `xmlgraphics-commons-2.10.jar`.
```suggestion
    install -Dm644 fop*/target/*.jar -t "$out/lib"
    install -Dm644 fop*/lib/*.jar -t "$out/lib"
```
