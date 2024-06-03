From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] rogauracore: init at 1.6.0
Date: Mon, 03 Jun 2024 12:26:20 +0000
Message-ID: <278570.rc1624365445@nixpkgs.nixlore.dev>
In-Reply-To: <278570.patch.9ae81ddf1fb6@nixpkgs.nixlore.dev>
References: <278570@nixpkgs.nixlore.dev> <278570.patch.9ae81ddf1fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278570#discussion_r1624365445
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rogauracore/package.nix b/pkgs/by-name/ro/rogauracore/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    mv rogauracore $out/bin

```suggestion
    install -Dm755 rogauracore $out/bin/
```
