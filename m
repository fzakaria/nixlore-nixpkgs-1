From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Sat, 18 Oct 2025 07:25:07 +0000
Message-ID: <424464.rc2441736126@nixpkgs.nixlore.dev>
In-Reply-To: <424464@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#discussion_r2441736126
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/plugins/example-builder.nix b/pkgs/by-name/na/navidrome/plugins/example-builder.nix
> @@ -0,0 +1,27 @@
> [...]
> +  buildPhase = ''
> +    GOOS=wasip1 GOARCH=wasm go build -buildmode=c-shared -o plugin.wasm ./plugins/examples/${pname}/...
> +  '';
> +
> +  installPhase = ''
> +    DEST=$out/share/plugins/${pname}
> +    install -m 755 -Dt $out/share/${pname} plugin.wasm plugins/examples/${pname}/manifest.json
> +  '';

```suggestion
  buildPhase = ''
    runHook preBuild
    
    GOOS=wasip1 GOARCH=wasm go build -buildmode=c-shared -o plugin.wasm ./plugins/examples/${pname}/...
    
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    
    DEST=$out/share/plugins/${pname}
    install -m 755 -Dt $out/share/${pname} plugin.wasm plugins/examples/${pname}/manifest.json
    
    runHook postInstall
  '';
```
