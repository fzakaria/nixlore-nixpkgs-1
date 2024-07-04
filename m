From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfie: init at 4.2
Date: Thu, 04 Jul 2024 16:14:37 +0000
Message-ID: <321007.rc1665891503@nixpkgs.nixlore.dev>
In-Reply-To: <321007.patch.920eac097f5c@nixpkgs.nixlore.dev>
References: <321007@nixpkgs.nixlore.dev> <321007.patch.920eac097f5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321007#discussion_r1665891503
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gf/gfie/package.nix b/pkgs/by-name/gf/gfie/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    qtwebengine
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv usr/share opt $out
> +    ln -s $out/opt/gfie-${finalAttrs.version}/gfie $out/bin/gfie
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    
    mkdir -p $out/bin
    mv usr/share opt $out
    ln -s $out/opt/gfie-${finalAttrs.version}/gfie $out/bin/gfie
    
    runHook postInstall
  '';
```
