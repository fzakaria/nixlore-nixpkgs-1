From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envoy-bin: init at 1.33.2
Date: Tue, 01 Apr 2025 21:18:29 +0000
Message-ID: <395023.rc2023691666@nixpkgs.nixlore.dev>
In-Reply-To: <395023.patch.b2f768a31c56@nixpkgs.nixlore.dev>
References: <395023@nixpkgs.nixlore.dev> <395023.patch.b2f768a31c56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395023#discussion_r2023691666
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/envoy-bin/package.nix b/pkgs/by-name/en/envoy-bin/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  buildInputs = [ makeWrapper ];
> +
> +  dontUnpack = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -m755 $src $out/bin/envoy

```suggestion
    runHook preInstall
    install -Dm744 $src $out/bin/envoy
    runHook postInstall
```
