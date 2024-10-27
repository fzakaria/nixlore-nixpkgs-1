From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autotier: init at 1.2.0, lib45d: init at 0.3.6, nixos/autotierfs: init module
Date: Sun, 27 Oct 2024 18:30:04 +0000
Message-ID: <335846.rc1818156232@nixpkgs.nixlore.dev>
In-Reply-To: <335846.patch.7d5d4d6e0f3b@nixpkgs.nixlore.dev>
References: <335846@nixpkgs.nixlore.dev> <335846.patch.7d5d4d6e0f3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335846#discussion_r1818156232
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lib45d/package.nix b/pkgs/by-name/li/lib45d/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/lib
> +    cp -f dist/shared/lib45d.so $out/lib/lib45d.so
> +
> +    mkdir -p $out/include/45d
> +    cp -f -r src/incl/45d/* $out/include/45d/
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    install -Dm755 -t $out/lib dist/shared/lib45d.so

    mkdir -p $out/include/45d
    cp -r src/incl/45d/* $out/include/45d/

    runHook postInstall
  '';
```
