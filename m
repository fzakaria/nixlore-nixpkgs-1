From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdhcoapp: init at 2.0.19
Date: Sun, 14 Apr 2024 18:01:54 +0000
Message-ID: <300051.rc1564849191@nixpkgs.nixlore.dev>
In-Reply-To: <300051.patch.65380e038b18@nixpkgs.nixlore.dev>
References: <300051@nixpkgs.nixlore.dev> <300051.patch.65380e038b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300051#discussion_r1564849191
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vd/vdhcoapp/package.nix b/pkgs/by-name/vd/vdhcoapp/package.nix
> @@ -63,6 +62,9 @@ buildNpmPackage rec {
>  
>    postInstall = ''
>      $out/bin/vdhcoapp install
> +    mkdir -p $out/lib/mozilla/native-messaging-hosts
> +    cp -rf /build/.mozilla/native-messaging-hosts/net.downloadhelper.coapp.json $out/lib/mozilla/native-messaging-hosts/net.downloadhelper.coapp.json

like elaborated in my comment here https://github.com/NixOS/nixpkgs/pull/300051#discussion_r1564635579 we can not rely on running `vdhcoapp install` as it will break reproducibility and hydra will likely not have a firefox running, thus not create a manifest for firefox.
