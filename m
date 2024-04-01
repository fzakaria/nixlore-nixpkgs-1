From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daytona-bin: init at 0.9.0
Date: Mon, 01 Apr 2024 09:17:23 +0000
Message-ID: <293826.rc1546147368@nixpkgs.nixlore.dev>
In-Reply-To: <293826.patch.b40e313686d1@nixpkgs.nixlore.dev>
References: <293826@nixpkgs.nixlore.dev> <293826.patch.b40e313686d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293826#discussion_r1546147368
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/daytona-bin/package.nix b/pkgs/by-name/da/daytona-bin/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin $out/share/daytona/providers
> +    cp -r $src $out/bin/daytona
> +    chmod +x $out/bin/daytona
> +    cp ${dayton-bin-provider-docker}/bin/daytona-docker-provider $out/share/daytona/providers/

IMO this is a a bit clearer.
```suggestion
    install -Dm755 $src $out/bin/daytona
    install -Dm755 ${daytona-bin-provider-docker}/bin/daytona-docker-provider -t $out/share/daytona/providers/
```
