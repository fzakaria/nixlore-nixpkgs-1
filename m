From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eas-cli: fix most functionalities missing and dangling symlink
Date: Wed, 19 Feb 2025 05:32:31 +0000
Message-ID: <382261.rc1960978033@nixpkgs.nixlore.dev>
In-Reply-To: <382261.patch.a293dbbda638@nixpkgs.nixlore.dev>
References: <382261@nixpkgs.nixlore.dev> <382261.patch.a293dbbda638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382261#discussion_r1960978033
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/eas-cli/package.nix b/pkgs/by-name/ea/eas-cli/package.nix
> @@ -30,23 +28,21 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> -    jq '. + {version: "${finalAttrs.version}"}' package.json > package.json.tmp
> -    mv package.json.tmp package.json
> +  # yarnInstallHook strips out build outputs within packages/eas-cli resulting in most commands missing from eas-cli.
> +  installPhase = ''
> +    mkdir -p $out/lib/node_modules/eas-cli-root
> +    yarn install --immutable --immutable-cache --offline --non-interactive --production --frozen-lockfile
> +    cp -r . $out/lib/node_modules/eas-cli-root
>    '';

```suggestion

    runHook preInstall
  '';
```
