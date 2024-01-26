From: "starsep" <starsep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gol: init at 0.2.0
Date: Fri, 26 Jan 2024 16:46:27 +0000
Message-ID: <283537.rc1467884580@nixpkgs.nixlore.dev>
In-Reply-To: <283537.rc1467248640@nixpkgs.nixlore.dev>
References: <283537@nixpkgs.nixlore.dev> <283537.rc1467248640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283537#discussion_r1467884580
X-GitHub-Login: starsep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gol/package.nix b/pkgs/by-name/go/gol/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,lib}
> +    cp /build/source/target/gol-tool-${version}-jar-with-dependencies.jar $out/lib/gol-tool.jar
> +
> +    makeWrapper ${jre}/bin/java $out/bin/gol \
> +      --add-flags "-cp $out/lib/gol-tool.jar" \

Almost the same according to https://stackoverflow.com/a/11922724
I used it because it was used in https://github.com/clarisma/gol-tool/blob/main/bin/gol
