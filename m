From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jsql-injection: init at 0.112
Date: Mon, 14 Apr 2025 22:29:08 +0000
Message-ID: <398510.rc2043074831@nixpkgs.nixlore.dev>
In-Reply-To: <398510.patch.c09e3fbf3423@nixpkgs.nixlore.dev>
References: <398510@nixpkgs.nixlore.dev> <398510.patch.c09e3fbf3423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398510#discussion_r2043074831
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsql-injection/package.nix b/pkgs/by-name/js/jsql-injection/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    mkdir -p $out/share/{applications,${pname}}
> +    mkdir -p $out/bin
> +
> +    # Install the JAR file
> +    cp $src $out/share/${pname}/${pname}.jar
> +
> +    # Create wrapper
> +    makeWrapper ${jre}/bin/java $out/bin/${pname} \

`lib.getExe` is more robust
```suggestion
    makeWrapper ${lib.getExe jre} $out/bin/jsql-injection \
```
