From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libx{dmcp,au,cb,11,ext}: refactor and move to pkgs/by-name from xorg namespace
Date: Sat, 07 Jun 2025 10:37:07 +0000
Message-ID: <402103.rc2133727187@nixpkgs.nixlore.dev>
In-Reply-To: <402103.patch.34f8d0118fd9@nixpkgs.nixlore.dev>
References: <402103@nixpkgs.nixlore.dev> <402103.patch.34f8d0118fd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402103#discussion_r2133727187
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libx11/package.nix b/pkgs/by-name/li/libx11/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    hash = "sha256-+gJvm7AST01sgI+a70BXqtZeezXY/0OVHO8Kvga7mpo=";
> +  };
> +
> +  strictDeps = true;
> +
> +  depsBuildBuild = [
> +    buildPackages.stdenv.cc
> +  ] ++ lib.optional stdenv.hostPlatform.isStatic (buildPackages.stdenv.cc.libc.static or null);

This seems odd to me, because we're checking the host platform but then adding inputs for the build platform. I know it was previously xorg.buildPackages.stdenv, so maybe buildPackages.stdenv is something else? Have you tried a static build? I'd expect it to be 

```suggestion
  ] ++ lib.optional stdenv.hostPlatform.isStatic (stdenv.cc.libc.static or null);
```
