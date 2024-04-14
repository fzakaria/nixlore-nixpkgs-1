From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdhcoapp: init at 2.0.19
Date: Sun, 14 Apr 2024 18:00:26 +0000
Message-ID: <300051.rc1564847997@nixpkgs.nixlore.dev>
In-Reply-To: <300051.patch.65380e038b18@nixpkgs.nixlore.dev>
References: <300051@nixpkgs.nixlore.dev> <300051.patch.65380e038b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300051#discussion_r1564847997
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
> +    echo "don't forget to add vdhcoapp to programs.firefox.nativeMessagingHosts.packages in your configuration.nix"

this will be likely run on hydra for caching on the binary cache, not sure if it helps the user to dig thru the hydra logs to find that.
