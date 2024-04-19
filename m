From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Fri, 19 Apr 2024 08:07:26 +0000
Message-ID: <302136.rc1571997144@nixpkgs.nixlore.dev>
In-Reply-To: <302136.rc1571934569@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev> <302136.rc1571934569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#discussion_r1571997144
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  };
> +
> +  assets = buildNpmPackage {
> +    pname = "${pname}-assets";
> +    inherit version src;
> +    npmDepsHash = "sha256-wuPUE6XuzzgKjpxZVgwh2wGut15M61WSBFG+YIZwOFM=";
> +    dontNpmBuild = true;
> +    installPhase = ''

@drupol It's already been done. :) The `installPhase` in the package is:

```
runHook preInstall
npm run build
cp -r ./public $out/
runHook postInstall
'';
```
