From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin: don't install packages using freeimage by default
Date: Mon, 15 Jan 2024 11:11:09 +0000
Message-ID: <281058.rc1452243391@nixpkgs.nixlore.dev>
In-Reply-To: <281058.patch.b833c891a3ca@nixpkgs.nixlore.dev>
References: <281058@nixpkgs.nixlore.dev> <281058.patch.b833c891a3ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281058#discussion_r1452243391
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/library/dtkgui/default.nix b/pkgs/desktops/deepin/library/dtkgui/default.nix
> @@ -65,6 +68,7 @@ stdenv.mkDerivation rec {
>      "-DMKSPECS_INSTALL_DIR=${placeholder "out"}/mkspecs/modules"
>      "-DQCH_INSTALL_DESTINATION=${placeholder "doc"}/${qtbase.qtDocPrefix}"
>      "-DCMAKE_INSTALL_LIBEXECDIR=${placeholder "dev"}/libexec"
> +    (lib.cmakeBool "DTK_DISABLE_EX_IMAGE_FORMAT" exImageFormatSupport)

should remove
