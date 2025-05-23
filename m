From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llhttp: 9.2.1 -> 9.3.0
Date: Fri, 23 May 2025 13:09:46 +0000
Message-ID: <406115.rc2104557086@nixpkgs.nixlore.dev>
In-Reply-To: <406115.patch.cc9c34ff0d3d@nixpkgs.nixlore.dev>
References: <406115@nixpkgs.nixlore.dev> <406115.patch.cc9c34ff0d3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406115#discussion_r2104557086
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llhttp/package.nix b/pkgs/by-name/ll/llhttp/package.nix
> @@ -28,9 +29,12 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    cmakeFlags = [
> -    "-DBUILD_STATIC_LIBS=ON"
> +    "-DBUILD_SHARED_LIBS=ON"

Looks like this change breaks restinio: ([full log](https://paste.fliegendewurst.eu/d0yb0c.log))

```
CMake Error at restinio/CMakeLists.txt:107 (message):
  Unable to identify how to depend on llhttp.  Giving up...
-- Configuring incomplete, errors occurred!
```
