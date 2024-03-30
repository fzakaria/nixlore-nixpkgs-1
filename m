From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luau-lsp: init at 1.28.1
Date: Sat, 30 Mar 2024 00:49:23 +0000
Message-ID: <297426.rc1544983313@nixpkgs.nixlore.dev>
In-Reply-To: <297426.patch.21ec21e58165@nixpkgs.nixlore.dev>
References: <297426@nixpkgs.nixlore.dev> <297426.patch.21ec21e58165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297426#discussion_r1544983313
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luau-lsp/package.nix b/pkgs/by-name/lu/luau-lsp/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    mkdir build && cd build
> +    cmake .. -DCMAKE_BUILD_TYPE=Release
> +    cmake --build . --target Luau.LanguageServer.CLI --config Release
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ./luau-lsp $out/bin/luau-lsp

```suggestion
    runHook preBuild
    mkdir build && cd build
    cmake .. -DCMAKE_BUILD_TYPE=Release
    cmake --build . --target Luau.LanguageServer.CLI --config Release
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    cp ./luau-lsp $out/bin/luau-lsp
    runHook postInstall
```

gotta run the phase hooks!
