From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 02 Jun 2025 15:35:38 +0000
Message-ID: <413255.rc2121525629@nixpkgs.nixlore.dev>
In-Reply-To: <413255.patch.c81e4553eb28@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev> <413255.patch.c81e4553eb28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#discussion_r2121525629
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -49,6 +128,16 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
>      '';
>    };
>  
> +  postPatch = ''
> +    substituteInPlace ThunkLibs/GuestLibs/CMakeLists.txt --replace "/usr/include/libdrm" "${devRootFS}/include/libdrm"
> +    substituteInPlace ThunkLibs/HostLibs/CMakeLists.txt --replace "/usr/include/libdrm" "${devRootFS}/include/libdrm"
> +    substituteInPlace ThunkLibs/GuestLibs/CMakeLists.txt --replace "/usr/include/wayland" "${devRootFS}/include/wayland"
> +    substituteInPlace ThunkLibs/HostLibs/CMakeLists.txt --replace "/usr/include/wayland" "${devRootFS}/include/wayland"

Please specify exact desired behavior with `--replace-fail`. Also you can merge the four calls into two like this

```
substituteInPlace path/to/file1.txt path/to/file2.txt ... \
  --replace-fail a b \
  --replace-fail c d \
  ...
```
