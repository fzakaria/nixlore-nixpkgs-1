From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dolphin-emu[-primehack]: cleanup, move to by-name
Date: Mon, 17 Mar 2025 13:38:44 +0000
Message-ID: <390208.rc1998753468@nixpkgs.nixlore.dev>
In-Reply-To: <390208.patch.5fe07e658060@nixpkgs.nixlore.dev>
References: <390208@nixpkgs.nixlore.dev> <390208.patch.5fe07e658060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390208#discussion_r1998753468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dolphin-emu-primehack/package.nix b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
> @@ -131,11 +132,11 @@ stdenv.mkDerivation rec {
> [...]
> -      substituteInPlace CMakeLists.txt --replace 'DISTRIBUTOR "None"' 'DISTRIBUTOR "NixOS"'
> +      substituteInPlace CMakeLists.txt --replace-fail 'DISTRIBUTOR "None"' 'DISTRIBUTOR "NixOS"'
>      ''
>      + lib.optionalString stdenv.hostPlatform.isDarwin ''
> -      substituteInPlace CMakeLists.txt --replace 'if(NOT APPLE)' 'if(true)'
> -      substituteInPlace CMakeLists.txt --replace 'if(LIBUSB_FOUND AND NOT APPLE)' 'if(LIBUSB_FOUND)'
> +      substituteInPlace CMakeLists.txt --replace-fail 'if(NOT APPLE)' 'if(true)'
> +      substituteInPlace CMakeLists.txt --replace-fail 'if(LIBUSB_FOUND AND NOT APPLE)' 'if(LIBUSB_FOUND)'

```suggestion
      substituteInPlace CMakeLists.txt \
        --replace-fail 'if(NOT APPLE)' 'if(true)' \
        --replace-fail 'if(LIBUSB_FOUND AND NOT APPLE)' 'if(LIBUSB_FOUND)'
```
