From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] myrescue: init at 0.9.8
Date: Sun, 18 Feb 2024 11:17:02 +0000
Message-ID: <289546.rc1493741394@nixpkgs.nixlore.dev>
In-Reply-To: <289546.patch.f42b16bb43db@nixpkgs.nixlore.dev>
References: <289546@nixpkgs.nixlore.dev> <289546.patch.f42b16bb43db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289546#discussion_r1493741394
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/myrescue/package.nix b/pkgs/by-name/my/myrescue/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  patches = [
> +    ./0001-darwin-build-fixes.patch
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp myrescue $out/bin/

I've seen several packages use install(1) and it seems this package would benefit from its use too:

```suggestion
    install -Dm755 myrescue -t $out/bin
```
