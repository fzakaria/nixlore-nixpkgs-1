From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Wed, 03 Jan 2024 13:23:26 +0000
Message-ID: <278454.rc1440448157@nixpkgs.nixlore.dev>
In-Reply-To: <278454.r1801983666@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.r1801983666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1440448157
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/mealie/default.nix b/pkgs/servers/web-apps/mealie/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +      '';
> +
> +      installPhase = ''
> +        runHook preInstall
> +        mv deps/${old.pname}/dist $out
> +        runHook postInstall
> +      '';
> +    });

At the very least, you shouldn't need `overrideAttrs` (my indentation might be wrong)

```suggestion
  frontend = mkYarnPackage {
    name = "mealie-frontend";
    src = "${src}/frontend";

    packageJSON = "${src}/frontend/package.json";
    yarnLock = "${src}/frontend/yarn.lock";

    doDist = false;

    buildPhase = ''
      runHook preBuild
      shopt -s dotglob

      rm deps/${old.pname}/node_modules
      mkdir deps/${old.pname}/node_modules
      pushd deps/${old.pname}/node_modules
      ln -s ../../../node_modules/* .
      popd
      export NUXT_TELEMETRY_DISABLED=1
      yarn --offline --non-interactive --production=false build
      yarn --offline --non-interactive --produciton=false generate

      runHook postBuild
    '';

    installPhase = ''
      runHook preInstall

      mv deps/${old.pname}/dist $out
    
       runHook postInstall
      '';
    };
```

Secondly: you need to give `yarnOfflineCache = fetchYarnDeps { ... }` (refer to e.g: `tandoor-recipes` for example). I think `mkYarnPackage` will result in IFD otherwise, which is forbidden in nixpkgs.

Thirdly: what's happening with `node_module` in `buildPhase`?
