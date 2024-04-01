From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daytona-bin: init at 0.9.0
Date: Mon, 01 Apr 2024 09:18:02 +0000
Message-ID: <293826.rc1546147814@nixpkgs.nixlore.dev>
In-Reply-To: <293826.r1970960831@nixpkgs.nixlore.dev>
References: <293826@nixpkgs.nixlore.dev> <293826.r1970960831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293826#discussion_r1546147814
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/daytona-bin/providers/docker/default.nix b/pkgs/by-name/da/daytona-bin/providers/docker/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp -r $src $out/bin/daytona-docker-provider
> +    chmod +x $out/bin/daytona-docker-provider

IMO this is a bit clearer
```suggestion
    install -Dm755 $src $out/bin/daytona-docker-provider
```
