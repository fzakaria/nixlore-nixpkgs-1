From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encore: init at version 1.39.0
Date: Fri, 19 Jul 2024 22:55:49 +0000
Message-ID: <328519.rc1685086880@nixpkgs.nixlore.dev>
In-Reply-To: <328519.r2189480773@nixpkgs.nixlore.dev>
References: <328519@nixpkgs.nixlore.dev> <328519.r2189480773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328519#discussion_r1685086880
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/encore/go.nix b/pkgs/by-name/en/encore/go.nix
> @@ -0,0 +1,80 @@
> [...]
> +      --goarch "${goarch stdenv.targetPlatform}"
> +
> +    mkdir -p $out/{bin,share/go}
> +
> +    cp -r dist/${stdenv.targetPlatform.parsed.kernel.name}_${
> +      goarch stdenv.targetPlatform
> +    }/encore-go/* $out/share/go
> +    ln -s $out/share/go/bin/go $out/bin/go-encore

```suggestion
    ln -s $out/share/go/bin/go $out/bin/go-encore
    runHook postInstall
```
