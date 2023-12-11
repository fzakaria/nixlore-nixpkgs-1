From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] web-ext: Include only production dependencies in build
Date: Mon, 11 Dec 2023 02:05:51 +0000
Message-ID: <273084.rc1421879137@nixpkgs.nixlore.dev>
In-Reply-To: <273084.patch.f66cb20232b5@nixpkgs.nixlore.dev>
References: <273084@nixpkgs.nixlore.dev> <273084.patch.f66cb20232b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273084#discussion_r1421879137
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/web-ext/default.nix b/pkgs/development/tools/web-ext/default.nix
> @@ -16,6 +17,15 @@ buildNpmPackage rec {
>  
>    npmDepsHash = "sha256-KPBKUjCxva11w/E+Qhlx+1vikpCL7Hr9MiKenYHEVSU=";
>  
> +  preBuild = ''
> +    export NODE_ENV=production
> +  '';

```suggestion
  env.NODE_ENV = "production";
```
