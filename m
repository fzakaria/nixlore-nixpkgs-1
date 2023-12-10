From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: devendor bundled git
Date: Sun, 10 Dec 2023 19:16:45 +0000
Message-ID: <273098.rc1421802303@nixpkgs.nixlore.dev>
In-Reply-To: <273098.rc1421597992@nixpkgs.nixlore.dev>
References: <273098@nixpkgs.nixlore.dev> <273098.rc1421597992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273098#discussion_r1421802303
X-GitHub-Login: kirillrdy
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

makeWrapper is the only way to go, as you have pointed out

>  Gitkraken while setting the GIT_SSL_CAINFO env var, it works as expected

can you provide a VM or a clone repo url to try to reproduce the issue ?
