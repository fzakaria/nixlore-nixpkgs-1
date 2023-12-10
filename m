From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passmark-performancetest: init at 11.0.1002
Date: Sun, 10 Dec 2023 23:36:38 +0000
Message-ID: <261158.rc1421839338@nixpkgs.nixlore.dev>
In-Reply-To: <261158@nixpkgs.nixlore.dev>
References: <261158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261158#discussion_r1421839338
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/passmark-performancetest/default.nix b/pkgs/tools/misc/passmark-performancetest/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    ncurses5
> +  ];
> +
> +  unpackPhase = "unzip $src";
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp PerformanceTest/pt_linux_* $out/bin/performancetest

```suggestion
    runHook preInstall
    install -Dm555 PerformanceTest/pt_linux_* "$out/bin/performancetest"
    runHook postInstall
```
