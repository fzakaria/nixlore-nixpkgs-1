From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: fix version in about page
Date: Fri, 30 May 2025 11:51:27 +0000
Message-ID: <411803.rc2115787832@nixpkgs.nixlore.dev>
In-Reply-To: <411803.patch.f2169b47e630@nixpkgs.nixlore.dev>
References: <411803@nixpkgs.nixlore.dev> <411803.patch.f2169b47e630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411803#discussion_r2115787832
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
> @@ -67,6 +68,10 @@ buildNpmPackage rec {
>      # disable telemetry
>      substituteInPlace packages/bruno-app/src/providers/App/index.js \
>        --replace-fail "useTelemetry({ version });" ""
> +
> +    # fix version reported in about page
> +    ${jq}/bin/jq '.version |= "${version}"' packages/bruno-electron/package.json > bruno-electron-package.json
> +    mv bruno-electron-package.json packages/bruno-electron/package.json

Nit: put dependencies in `nativeBuildInputs` instead, and use `sponge` (available in `moreutils` package) to edit the file "in place".  However having one less build time dependency is also a positive, so maybe keep it as it, it's your choice :)
```suggestion
    jq '.version |= "${version}"' packages/bruno-electron/package.json | sponge packages/bruno-electron/package.json
```
