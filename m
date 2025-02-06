From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displayplacer: init at 1.4.0
Date: Thu, 06 Feb 2025 17:06:11 +0000
Message-ID: <375601.rc1945118886@nixpkgs.nixlore.dev>
In-Reply-To: <375601.patch.e39bdd259885@nixpkgs.nixlore.dev>
References: <375601@nixpkgs.nixlore.dev> <375601.patch.e39bdd259885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375601#discussion_r1945118886
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/displayplacer/package.nix b/pkgs/by-name/di/displayplacer/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    darwin.apple_sdk.frameworks.Foundation
> +    darwin.apple_sdk.frameworks.IOKit
> +    darwin.apple_sdk.frameworks.SkyLight
> +    darwin.apple_sdk.frameworks.System
> +  ];
> +
> +  buildPhase = ''
> +    make -C src displayplacer

```suggestion
    runHook preBuild

    make -C src displayplacer
    
    runHook postBuild
```
