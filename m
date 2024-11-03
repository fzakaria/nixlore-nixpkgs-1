From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tiddit: init at 3.6.1
Date: Sun, 03 Nov 2024 03:47:01 +0000
Message-ID: <312995.rc1826897267@nixpkgs.nixlore.dev>
In-Reply-To: <312995.patch.602605237b42@nixpkgs.nixlore.dev>
References: <312995@nixpkgs.nixlore.dev> <312995.patch.602605237b42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312995#discussion_r1826897267
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fermi2/package.nix b/pkgs/by-name/fe/fermi2/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildInputs = [ zlib ];
> +
> +  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp fermi2 $out/bin
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    
    install -Dm755 fermi2 -t $out/bin
    
    runHook postInstall
  '';
```
