From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srec: init at 0-unstable-2015-03-06
Date: Fri, 14 Jun 2024 12:10:21 +0000
Message-ID: <314652.rc1639727517@nixpkgs.nixlore.dev>
In-Reply-To: <314652.patch.5991489f9702@nixpkgs.nixlore.dev>
References: <314652@nixpkgs.nixlore.dev> <314652.patch.5991489f9702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314652#discussion_r1639727517
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sr/srec/package.nix b/pkgs/by-name/sr/srec/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    hash = "sha256-HnQ64CPOA7m4FkMIRI3bx8kySY6uUihVKlfKYqxufSc=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p "$out/bin"
> +    cp bin2srec "$out/bin"
> +    cp srec2bin "$out/bin"
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
  
    mkdir -p "$out/bin"
    cp bin2srec "$out/bin"
    cp srec2bin "$out/bin"
    
    runHook postInstall
  '';
```
```suggestion
  installPhase = ''
    mkdir -p "$out/bin"
    cp bin2srec "$out/bin"
    cp srec2bin "$out/bin"
  '';
```
