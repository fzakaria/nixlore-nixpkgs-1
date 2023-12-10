From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: devendor bundled git
Date: Sun, 10 Dec 2023 21:08:45 +0000
Message-ID: <273098.rc1421816771@nixpkgs.nixlore.dev>
In-Reply-To: <273098.rc1421597992@nixpkgs.nixlore.dev>
References: <273098@nixpkgs.nixlore.dev> <273098.rc1421597992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273098#discussion_r1421816771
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

I thought It could be reproduced with public repository, either way. Cloning via gitkraken worked for me, without the need to set ssl CA cert.

So, unless we can reproduce the issue, there is no need to do anything
