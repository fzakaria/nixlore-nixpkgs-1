From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aliza: init at 1.9.7
Date: Fri, 02 Feb 2024 02:50:52 +0000
Message-ID: <285657.rc1475453967@nixpkgs.nixlore.dev>
In-Reply-To: <285657.patch.8ac146b3c55f@nixpkgs.nixlore.dev>
References: <285657@nixpkgs.nixlore.dev> <285657.patch.8ac146b3c55f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285657#discussion_r1475453967
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/medicine/aliza/default.nix b/pkgs/applications/science/medicine/aliza/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    "-DITK_DIR:STRING=${pkgs.itk}"
> +    "-DMDCM_USE_SYSTEM_ZLIB:BOOL=ON"
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin/
> +    cp ./bin/* $out/bin/

```suggestion
    install -Dm555 ./bin/* -t $out/bin
```
