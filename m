From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: devendor bundled git
Date: Sun, 10 Dec 2023 22:39:53 +0000
Message-ID: <273098.rc1421830423@nixpkgs.nixlore.dev>
In-Reply-To: <273098.rc1421597992@nixpkgs.nixlore.dev>
References: <273098@nixpkgs.nixlore.dev> <273098.rc1421597992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273098#discussion_r1421830423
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

this seems to work

```
@@ -118,7 +166,6 @@ let
       cp -R $src/* $out/share/${pname}
 
       mkdir -p $out/bin
-      ln -s $out/share/${pname}/${pname} $out/bin/
 
       mkdir -p $out/share/pixmaps
       cp ${pname}.png $out/share/pixmaps/${pname}.png
@@ -127,6 +174,8 @@ let
     '';
 
     postFixup = ''
+      makeWrapper $out/share/${pname}/${pname} $out/bin/gitkraken --set GIT_SSL_CAINFO "${cacert}/etc/ssl/certs/ca-bundle.crt"
+
```
