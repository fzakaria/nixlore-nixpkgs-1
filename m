From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] affine: 0.18.1 -> 0.19.6
Date: Fri, 31 Jan 2025 08:44:28 +0000
Message-ID: <376156.rc1936877407@nixpkgs.nixlore.dev>
In-Reply-To: <376156.patch.a40c55f88f8e@nixpkgs.nixlore.dev>
References: <376156@nixpkgs.nixlore.dev> <376156.patch.a40c55f88f8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376156#discussion_r1936877407
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/affine/package.nix b/pkgs/by-name/af/affine/package.nix
> @@ -35,212 +35,204 @@ let
> [...]
> +      mkdir -p $out
> +      yarn config set enableTelemetry false
> +      yarn config set cacheFolder $out
> +      yarn config set enableGlobalCache false
> +      yarn config set supportedArchitectures --json "$supportedArchitectures"
> +
> +      yarn install --immutable --mode=skip-build
> +    '';

```suggestion
    buildPhase = ''
      runHook preBuild
      
      export HOME="$NIX_BUILD_TOP"
      export CI=1

      mkdir -p $out
      yarn config set enableTelemetry false
      yarn config set cacheFolder $out
      yarn config set enableGlobalCache false
      yarn config set supportedArchitectures --json "$supportedArchitectures"

      yarn install --immutable --mode=skip-build
      
      runHook postBuild
    '';
```
