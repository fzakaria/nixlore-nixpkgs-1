From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openrct2: 0.4.19.1 -> 0.4.20, asset fixes and overall cleanup
Date: Fri, 28 Feb 2025 19:40:00 +0000
Message-ID: <385785.rc1975927818@nixpkgs.nixlore.dev>
In-Reply-To: <385785.patch.4e9ed37e1cf1@nixpkgs.nixlore.dev>
References: <385785@nixpkgs.nixlore.dev> <385785.patch.4e9ed37e1cf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385785#discussion_r1975927818
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
> @@ -141,12 +138,15 @@ stdenv.mkDerivation {
> [...]
>      description = "Open source re-implementation of RollerCoaster Tycoon 2 (original game required)";
>      homepage = "https://openrct2.io/";
>      downloadPage = "https://github.com/OpenRCT2/OpenRCT2/releases";
> -    license = licenses.gpl3Only;
> -    platforms = platforms.linux;
> -    maintainers = with maintainers; [ oxzi ];
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.all;

When initially packaging OpenRCT2, I have restricted the platforms to Linux as it failed to build for macOS, <https://github.com/NixOS/nixpkgs/pull/30409#issuecomment-336645134>. As you have written yourself, you have not tested this.

Unfortunately, the CI is still unhappy about this one, <https://github.com/NixOS/nixpkgs/runs/37987623535>:
```
       >   Could NOT find Threads (missing: Threads_FOUND)
       > Call Stack (most recent call first):
       >   /nix/store/09z9lbk25n46m7fb6snmsf2hipqw45pp-cmake-3.31.5/share/cmake-3.31/Modules/FindPackageHandleStandardArgs.cmake:603 (_FPHSA_FAILURE_MESSAGE)
       >   /nix/store/09z9lbk25n46m7fb6snmsf2hipqw45pp-cmake-3.31.5/share/cmake-3.31/Modules/FindThreads.cmake:226 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
       >   src/openrct2/CMakeLists.txt:181 (find_package)
       >   CMakeLists.txt:381 (include)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/5nxs1791jpz6dzcx7c2i58wrvpkx3yjh-openrct2-0.4.20.drv'.
```
Thus, I would advise keeping the support limited to Linux.
