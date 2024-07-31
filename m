From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Wed, 31 Jul 2024 13:19:07 +0000
Message-ID: <331150.rc1698497174@nixpkgs.nixlore.dev>
In-Reply-To: <331150.rc1698369465@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev> <331150.rc1698369465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1698497174
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -1,114 +1,167 @@
> [...]
> -    "--prefix PATH : ${lib.makeBinPath [desktop-file-utils]}"
> -    "--set APPIMAGE $out/bin/${meta.mainProgram}" # Make associating with nxm links work on Linux
> +    # Make associating with nxm links work on Linux
> +    # TODO: is this still needed when we use INSTALLATION_METHOD_PACKAGE_MANAGER?
> +    "--set APPIMAGE ${placeholder "out"}/bin/${meta.mainProgram}"
>    ];
> 
> +  propagatedBuildInputs = [ (_7zz.override { inherit enableUnfree; }) ];

Looking in the wrapper script, I can't see any propagated inputs or runtimeDeps being added to the PATH:

```sh
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/XXX-dotnet-runtime-8.0.7/bin'':'/':'}
PATH='/nix/store/XXX-dotnet-runtime-8.0.7/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
```
