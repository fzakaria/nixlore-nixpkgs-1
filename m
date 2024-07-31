From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Wed, 31 Jul 2024 11:43:17 +0000
Message-ID: <331150.rc1698369465@nixpkgs.nixlore.dev>
In-Reply-To: <331150.patch.631c290176cd@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev> <331150.patch.631c290176cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1698369465
X-GitHub-Login: SuperSandro2000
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

If this is just needed at runtime, we might as well leave it up to the user to add it to PATH.
