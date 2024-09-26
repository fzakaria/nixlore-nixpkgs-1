From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apotris: init at 4.1.0
Date: Thu, 26 Sep 2024 15:39:26 +0000
Message-ID: <344427.rc1777338100@nixpkgs.nixlore.dev>
In-Reply-To: <344427.rc1776183614@nixpkgs.nixlore.dev>
References: <344427@nixpkgs.nixlore.dev> <344427.rc1776183614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344427#discussion_r1777338100
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apotris/package.nix b/pkgs/by-name/ap/apotris/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    patchShebangs tools/bin2s.py
> +  '';
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    python3
> +    cmake

> Why cmake?

without cmake:
```
apotris> Program xxd found: YES (/nix/store/kbm4h3cbywk2s8mgsmamqb2n5c571bz7-xxd-tinyxxd-1.3.5/bin/xxd)
apotris> meson.build:128: WARNING: Consider using the built-in warning_level option instead of using "-Wall".
apotris> Found pkg-config: YES (/nix/store/02vzklfgfpaf457rq927fq3jj5hn133f-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
apotris> WARNING: Static library 'opus' not found for dependency 'opus', may not be statically linked
apotris> Run-time dependency opus found: YES 1.5.2
apotris> WARNING: Static library 'ogg' not found for dependency 'ogg', may not be statically linked
apotris> Run-time dependency ogg found: YES 1.3.5
apotris> Did not find CMake 'cmake'
apotris> Found CMake: NO
```
and build failed.
