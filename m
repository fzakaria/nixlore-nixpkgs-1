From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] craftos-pc: reduce closure size, install `.desktop` and icons
Date: Sun, 05 May 2024 17:26:31 +0000
Message-ID: <309113.rc1590367977@nixpkgs.nixlore.dev>
In-Reply-To: <309113.patch.6631259d7c64@nixpkgs.nixlore.dev>
References: <309113@nixpkgs.nixlore.dev> <309113.patch.6631259d7c64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309113#discussion_r1590367977
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/craftos-pc/default.nix b/pkgs/applications/emulators/craftos-pc/default.nix
> @@ -40,7 +43,8 @@ stdenv.mkDerivation rec {
>      hash = "sha256-ozebHgUgwdqYtWAyL+EdwpjEvZC+PkWcLYCPWz2FjSw=";
>    };
>  
> -  buildInputs = [ patchelf poco openssl SDL2 SDL2_mixer ncurses libpng pngpp libwebp ];
> +  nativeBuildInputs = [ patchelf copyDesktopItems unzip ];
> +  buildInputs = [ poco openssl SDL2 SDL2_mixer ncurses libpng pngpp libwebp ];

[This] may help prevent similar issues in the future
```suggestion
  buildInputs = [ poco openssl SDL2 SDL2_mixer ncurses libpng pngpp libwebp ];
  strictDeps = true;
```
[This]: https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-dependencies-reference
