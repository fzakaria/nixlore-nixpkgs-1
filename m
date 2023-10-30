From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: osl
Date: Mon, 30 Oct 2023 15:15:36 +0000
Message-ID: <262633.c1785440463@nixpkgs.nixlore.dev>
In-Reply-To: <262633@nixpkgs.nixlore.dev>
References: <262633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262633#issuecomment-1785440463
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have verified that the problem exists with the current `openimageio` derivation even with version `2.4.11.1`, which was updated away from in [June](https://github.com/NixOS/nixpkgs/commit/1f1c63f98d8ee047e4e6bfe045ad233c73402f5b). 
```
› rg 2.4.11.1 pkgs/development/libraries/openimageio/default.nix
19:  version = "2.4.11.1";

› nix build .#openimageio.dev -L
warning: Git tree '/home/space/repos/nixpkgs' is dirty

nixpkgs on  master via   on ☁️  (eu-central-1) took 10s 
› bat result-dev/lib/cmake/OpenImageIO/OpenImageIOConfig.cmake | rg 'define ZLIB'
        find_dependency(ZLIB 1.3.#define ZLIB_VERSION "1.3")  # Because OpenEXR doesn't do it
```

I guess somehow the ZLIB_VERSION is replaced improperly [here](https://github.com/AcademySoftwareFoundation/OpenImageIO/blob/790b08bab46c4cbcb46cbec2496973bcc3b26069/src/cmake/Config.cmake.in#L19), but I've got no idea what could be causing it, and I'm really confused why it's only become a problem recently, as it doesn't look like osl has been touched in [the last 3 months](https://github.com/NixOS/nixpkgs/commits/nixpkgs-unstable/pkgs/development/compilers/osl/default.nix) either.
