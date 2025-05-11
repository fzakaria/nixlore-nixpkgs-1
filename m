From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plant-it: init at 0.10.0
Date: Sun, 11 May 2025 13:01:54 +0000
Message-ID: <404158.rc2083518786@nixpkgs.nixlore.dev>
In-Reply-To: <404158.patch.e2b421c16910@nixpkgs.nixlore.dev>
References: <404158@nixpkgs.nixlore.dev> <404158.patch.e2b421c16910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404158#discussion_r2083518786
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plant-it/package.nix b/pkgs/by-name/pl/plant-it/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm644 target/plant-it-*.jar $out/share/plant-it/plant-it.jar
> +
> +    makeBinaryWrapper ${jdk21_headless}/bin/java $out/bin/plant-it --add-flags "-jar $out/share/plant-it/plant-it.jar"

```suggestion
    makeWrapper ${jdk21_headless}/bin/java $out/bin/plant-it --add-flags "-jar $out/share/plant-it/plant-it.jar"
```
Are you sure this works? While the attribute name is `makeBinaryWrapper`, the function itself should be the same. It's a *drop-in* replacement.
