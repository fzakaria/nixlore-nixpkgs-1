From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium-next-{desktop,server}: init at 0.90.12
Date: Sun, 12 Jan 2025 03:51:46 +0000
Message-ID: <356930.rc1912361609@nixpkgs.nixlore.dev>
In-Reply-To: <356930.patch.4fcdf7069292@nixpkgs.nixlore.dev>
References: <356930@nixpkgs.nixlore.dev> <356930.patch.4fcdf7069292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356930#discussion_r1912361609
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trilium-next-server/package.nix b/pkgs/by-name/tr/trilium-next-server/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  patches = [
> +    # patch logger to use console instead of rolling files
> +    ./0001-Use-console-logger-instead-of-rolling-files.patch
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin

```suggestion
```

nit: I think it could be dropped as iirc `makeWrapper` does this
