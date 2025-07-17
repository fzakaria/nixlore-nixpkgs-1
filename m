From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blender: 4.4 -> 4.5
Date: Thu, 17 Jul 2025 03:21:20 +0000
Message-ID: <415996.rc2212063589@nixpkgs.nixlore.dev>
In-Reply-To: <415996.rc2211967187@nixpkgs.nixlore.dev>
References: <415996@nixpkgs.nixlore.dev> <415996.rc2211967187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415996#discussion_r2212063589
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -231,6 +239,7 @@ stdenv'.mkDerivation (finalAttrs: {
>      [
>        alembic
>        boost
> +      clipper2

```
       > CMake Error at /nix/store/l58ciwrsn23rs9j26k28kkwc369y274l-manifold-3.1.1/lib/cmake/manifold/manifoldConfig.cmake:18 (find_package):
       >   By not providing "FindClipper2.cmake" in CMAKE_MODULE_PATH this project has
       >   asked CMake to find a package configuration file provided by "Clipper2",
       >   but CMake did not find one.
```

interesting, feels like this is a problem with manifold itself, since it doesn’t seem like already-built manifold should need its dep’s src?
