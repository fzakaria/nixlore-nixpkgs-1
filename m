From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat: fix OpenGL dependencies
Date: Mon, 07 Jul 2025 05:24:14 +0000
Message-ID: <423076.rc2188998766@nixpkgs.nixlore.dev>
In-Reply-To: <423076.rc2188855006@nixpkgs.nixlore.dev>
References: <423076@nixpkgs.nixlore.dev> <423076.rc2188855006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423076#discussion_r2188998766
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluffychat/package.nix b/pkgs/by-name/fl/fluffychat/package.nix
> @@ -44,6 +46,17 @@ flutter332.buildFlutterApplication (
>  
>      inherit targetFlutterPlatform;
>  
> +    # Provide OpenGL and PulseAudio for the Flutter application.
> +    extraWrapProgramArgs = ''
> +      --set LD_LIBRARY_PATH ${
> +        lib.makeLibraryPath [
> +          mesa

@emaryn Replacing `mesa` with `libgbm` in `extraWrapProgramArgs` results in "No available configurations for given pixel format",

@Aleksanaa Other flutter apps also have this problem ("No available configurations for given pixel format"). Other GUI apps work normally: browsers, Qt apps, text editors etc. Some Qt apps need the following setting though `QT_QUICK_BACKEND=software`. Other Qt apps (e.g. qbittorrent) work out of box. There is no real graphics card there. The OS a VM in [QubesOS](https://www.qubes-os.org/) with nix manually installed.
