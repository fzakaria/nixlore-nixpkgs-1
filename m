From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tiddit: init at 3.6.1
Date: Sun, 03 Nov 2024 03:48:02 +0000
Message-ID: <312995.rc1826897386@nixpkgs.nixlore.dev>
In-Reply-To: <312995.patch.196f141973be@nixpkgs.nixlore.dev>
References: <312995@nixpkgs.nixlore.dev> <312995.patch.196f141973be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312995#discussion_r1826897386
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/ropebwt2/package.nix b/pkgs/by-name/ro/ropebwt2/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  buildInputs = [ zlib ];
> +  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ropebwt2 $out/bin
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    
    install -Dm755 ropebwt2 -t $out/bin
    
    runHook postInstall
  '';
```
