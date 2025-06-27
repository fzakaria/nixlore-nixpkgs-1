From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: nixos/openthread-border-router
Date: Fri, 27 Jun 2025 13:48:08 +0000
Message-ID: <417435.rc2172088227@nixpkgs.nixlore.dev>
In-Reply-To: <417435.patch.5b7f9958a9d0@nixpkgs.nixlore.dev>
References: <417435@nixpkgs.nixlore.dev> <417435.patch.5b7f9958a9d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417435#discussion_r2172088227
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +  patches = [ ./otbr-fix-vendored.patch ];
> +  postPatch = ''
> +    rm -rf third_party/{cJSON,http-parser}
> +    cp src/web/web-service/frontend/package-lock.json .
> +    cp src/web/web-service/frontend/package.json .
> +  '';

You should be able to avoid patches by skipping npm build and copying the modules where the build system expects it

https://github.com/mrene/nixpkgs/blob/4971153bbe7fdc3d61074b77a5ccd6e4817a7b38/pkgs/by-name/op/openthread-border-router/package.nix#L29-L35
```nix
  frontendModules = buildNpmPackage {
    pname = "${pname}-frontend";
    inherit version;
    src = "${src}/src/web/web-service/frontend";
    npmDepsHash = "sha256-7UVfPICyIbHEClpr3p7eDR46OUzS8mVf6P7phnDpVLk=";
    dontNpmBuild = true;
  };
```

https://github.com/mrene/nixpkgs/blob/4971153bbe7fdc3d61074b77a5ccd6e4817a7b38/pkgs/by-name/op/openthread-border-router/package.nix#L54-L57
```nix
  # Adding npmConfigHook and manually passing fetchNpmDeps was resulting in ENOTCACHED errors
  postConfigure = ''
    ln -sf ${frontendModules}/lib/node_modules/otbr-web/node_modules ./src/web/web-service/frontend/
  '';
```
