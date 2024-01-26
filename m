From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gol: init at 0.2.0
Date: Fri, 26 Jan 2024 06:05:51 +0000
Message-ID: <283537.rc1467248640@nixpkgs.nixlore.dev>
In-Reply-To: <283537.patch.a369e8a54d1c@nixpkgs.nixlore.dev>
References: <283537@nixpkgs.nixlore.dev> <283537.patch.a369e8a54d1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283537#discussion_r1467248640
X-GitHub-Login: GetPsyched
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

Unfamiliar with the `-cp` flag in the `java` command. Does this do the same thing as `-jar`?
