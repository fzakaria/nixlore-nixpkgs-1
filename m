From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: devendor bundled git
Date: Sat, 09 Dec 2023 23:51:54 +0000
Message-ID: <273098.rc1421610508@nixpkgs.nixlore.dev>
In-Reply-To: <273098.rc1421597992@nixpkgs.nixlore.dev>
References: <273098@nixpkgs.nixlore.dev> <273098.rc1421597992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273098#discussion_r1421610508
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitkraken/default.nix b/pkgs/applications/version-management/gitkraken/default.nix
> @@ -103,9 +106,11 @@ let
>        comment = "Graphical Git client from Axosoft";
>      }) ];
>  
> -    nativeBuildInputs = [ copyDesktopItems makeWrapper wrapGAppsHook ];
> +    nativeBuildInputs = [ copyDesktopItems makeWrapper wrapGAppsHook cacert ];
>      buildInputs = [ gtk3 gnome.adwaita-icon-theme ];
>  
> +    env.GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";

Well I’m testing it by building from [my nixpkgs repository branch `gitkraken-bundled`](https://github.com/nicolas-goudry/nixpkgs/tree/gitkraken-bundled-git) with the following command:
```
NIXPKGS_ALLOW_UNFREE=1 nix-build -A gitkraken
```
Then I pick up the directory and run:
```
/nix/store/<build-dir>/bin/gitkraken
```
I made sure to force the rebuild by adding/updating an `echo` inside the installPhase.

**UPDATE**

Something is not right. I removed the `GIT_SSL_CAINFO` env var altogether and it’s still working.

I also made sure that the Gitkraken config stated to use the bundled git executable.
