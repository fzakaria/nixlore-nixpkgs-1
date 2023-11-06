From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 3.32.3 -> 3.34.0
Date: Mon, 06 Nov 2023 20:05:24 +0000
Message-ID: <264871.rc1383913084@nixpkgs.nixlore.dev>
In-Reply-To: <264871.patch.f495f2355407@nixpkgs.nixlore.dev>
References: <264871@nixpkgs.nixlore.dev> <264871.patch.f495f2355407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264871#discussion_r1383913084
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -156,8 +152,9 @@ in mkDerivation rec {
>    '';
>  
>    cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"
>      "-DWITH_3D=True"
> -    "-DWITH_PDAL=TRUE"
> +    "-DWITH_PDAL=True"

```suggestion
    (lib.cmakeBool "WITH_PDAL" true)
```
