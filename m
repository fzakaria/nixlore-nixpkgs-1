From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mimalloc: Fixes and portability improvements
Date: Sat, 15 Feb 2025 14:19:30 +0000
Message-ID: <380289.rc1957126213@nixpkgs.nixlore.dev>
In-Reply-To: <380289.patch.d8e96f11bba3@nixpkgs.nixlore.dev>
References: <380289@nixpkgs.nixlore.dev> <380289.patch.d8e96f11bba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380289#discussion_r1957126213
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mimalloc/package.nix b/pkgs/by-name/mi/mimalloc/package.nix
> @@ -34,15 +35,32 @@ stdenv.mkDerivation rec {
> [...]
> -  cmakeFlags =
> -    [ "-DMI_INSTALL_TOPLEVEL=ON" ]
> -    ++ lib.optionals secureBuild [ "-DMI_SECURE=ON" ]
> -    ++ lib.optionals stdenv.hostPlatform.isStatic [ "-DMI_BUILD_SHARED=OFF" ]
> -    ++ lib.optionals (!doCheck) [ "-DMI_BUILD_TESTS=OFF" ];
> +  cmakeFlags = [
> +    (lib.cmakeBool "MI_INSTALL_TOPLEVEL" true)
> +    (lib.cmakeBool "DMI_SECURE" secureBuild)

```suggestion
    (lib.cmakeBool "MI_SECURE" secureBuild)
```
