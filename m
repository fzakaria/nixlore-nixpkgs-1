From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Thu, 06 Nov 2025 16:49:43 +0000
Message-ID: <424464.rc2499869705@nixpkgs.nixlore.dev>
In-Reply-To: <424464@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#discussion_r2499869705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/plugins/main-repo-plugin-builder.nix b/pkgs/by-name/na/navidrome/plugins/main-repo-plugin-builder.nix
> @@ -0,0 +1,31 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    DEST=$out/share/plugins/${pname}
> +    install -m 755 -Dt $out/share/${pname} plugin.wasm plugins/examples/${pname}/manifest.json

```suggestion
    GOOS=wasip1 GOARCH=wasm go build -buildmode=c-shared -o plugin.wasm ./plugins/examples/${name}/...

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    DEST=$out/share/plugins/${name}
    install -m 755 -Dt $out/share/${name} plugin.wasm plugins/examples/${name}/manifest.json
```
Using pname like this is an anti feature but since we have a legitimate usecase here, we should probably use the input variable name instead.
