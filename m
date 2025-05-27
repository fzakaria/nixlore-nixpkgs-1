From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaak: added darwin support; fix version
Date: Tue, 27 May 2025 03:58:46 +0000
Message-ID: <409672.rc2108110868@nixpkgs.nixlore.dev>
In-Reply-To: <409672.patch.69c0260d343e@nixpkgs.nixlore.dev>
References: <409672@nixpkgs.nixlore.dev> <409672.patch.69c0260d343e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409672#discussion_r2108110868
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
> @@ -54,31 +55,44 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +      --replace-fail '"createUpdaterArtifacts": "v1Compatible"' '"createUpdaterArtifacts": false' \
> +      --replace-fail '"0.0.0"' '"${finalAttrs.version}"'
>      substituteInPlace package.json \
>        --replace-fail '"bootstrap:vendor-node": "node scripts/vendor-node.cjs",' "" \
>        --replace-fail '"bootstrap:vendor-protoc": "node scripts/vendor-protoc.cjs",' ""
>    '';
>  
> +  archPlatforms =

Nit: Maybe move `archPlatforms` into a `let ... in` block, as it's not a valid attribute of mkDerivation?

```
preBuild =
  let
    archPlatforms = ... 
  in
  ''
    mkdir -p ...
  ''
```
