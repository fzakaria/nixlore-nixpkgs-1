From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passes: fix reference to zint
Date: Fri, 18 Apr 2025 13:39:17 +0000
Message-ID: <399403.rc2050639959@nixpkgs.nixlore.dev>
In-Reply-To: <399403.patch.209916c58ee0@nixpkgs.nixlore.dev>
References: <399403@nixpkgs.nixlore.dev> <399403.patch.209916c58ee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399403#discussion_r2050639959
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passes/package.nix b/pkgs/by-name/pa/passes/package.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    postPatch = ''
>      substituteInPlace src/model/meson.build \
> -      --replace-fail /app/lib ${zint}/lib
> +      --replace-fail /app/lib ${zint.lib}/lib

We should probably use `getLib` in case the output gets changed again

```suggestion
      --replace-fail /app/lib ${lib.getLib zint}/lib
```
