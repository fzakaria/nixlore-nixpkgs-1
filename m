From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bruno-cli: init at 1.34.2, bruno: 1.34 -> 1.34.2
Date: Fri, 08 Nov 2024 05:42:06 +0000
Message-ID: <354339.rc1833732513@nixpkgs.nixlore.dev>
In-Reply-To: <354339.patch.3649bd752c8d@nixpkgs.nixlore.dev>
References: <354339@nixpkgs.nixlore.dev> <354339.patch.3649bd752c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354339#discussion_r1833732513
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruno-cli/package.nix b/pkgs/by-name/br/bruno-cli/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  dontNpmBuild = true;
> +  postBuild = ''
> +    npm run build --workspace=packages/bruno-common
> +    npm run build --workspace=packages/bruno-query
> +    npm run build --workspace=packages/bruno-graphql-docs
> +
> +    npm run sandbox:bundle-libraries --workspace=packages/bruno-js
> +  '';

Minor nit, feel free to ignore if you prefer the current style
(same thing for `bruno`)
```suggestion
  buildPhase = ''
   runHook preBuild

    npm run build --workspace=packages/bruno-common
    npm run build --workspace=packages/bruno-query
    npm run build --workspace=packages/bruno-graphql-docs

    npm run sandbox:bundle-libraries --workspace=packages/bruno-js

    runHook postBuild
  '';
```
