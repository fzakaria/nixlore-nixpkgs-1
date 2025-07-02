From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Wed, 02 Jul 2025 12:49:26 +0000
Message-ID: <419604.rc2179971012@nixpkgs.nixlore.dev>
In-Reply-To: <419604.patch.4acc22caf616@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev> <419604.patch.4acc22caf616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#discussion_r2179971012
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -1,60 +1,147 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuild
>  
> -  passthru.updateScript = nix-update-script { };
> +    export MODELS_JSON="$(cat ${modelsDevData})"
> +    bun build --define OPENCODE_VERSION="'${version}'" --compile --minify --target=${
> +      bun-target.${stdenv.hostPlatform.system}
> +    } --outfile=opencode ./packages/opencode/src/index.ts ${opencode-tui}/bin/opencode

```suggestion
    bun build \
      --define OPENCODE_VERSION="'${version}'" \
      --compile \
      --minify \
      --target=${bun-target.${stdenv.hostPlatform.system}} \
      --outfile=opencode \
      ./packages/opencode/src/index.ts ${opencode-tui}/bin/opencode
```

Nit (can be ignored): This would be more readable.
