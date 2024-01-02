From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra-nightly,citra-canary: 2043 -> 2070, 2695 -> 2740
Date: Tue, 02 Jan 2024 02:58:59 +0000
Message-ID: <277594.rc1439129770@nixpkgs.nixlore.dev>
In-Reply-To: <277594.patch.89cdc5e150a1@nixpkgs.nixlore.dev>
References: <277594@nixpkgs.nixlore.dev> <277594.patch.89cdc5e150a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277594#discussion_r1439129770
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/citra/generic.nix b/pkgs/applications/emulators/citra/generic.nix
> @@ -108,6 +109,9 @@ stdenv.mkDerivation {
>  
>      # Add versions
>      echo 'set(BUILD_FULLNAME "${branchCaptialized} ${version}")' >> CMakeModules/GenerateBuildInfo.cmake
> +
> +    # Add gamemode
> +    substituteInPlace externals/gamemode/include/gamemode_client.h --replace "libgamemode.so.0" "${gamemode.lib}/lib/libgamemode.so.0"

nitpick, otherwise lgtm.
```suggestion
    substituteInPlace externals/gamemode/include/gamemode_client.h --replace "libgamemode.so.0" "${lib.getLib gamemode}/lib/libgamemode.so.0"
```
