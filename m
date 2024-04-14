From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdhcoapp: init at 2.0.19
Date: Sun, 14 Apr 2024 11:24:08 +0000
Message-ID: <300051.rc1564639415@nixpkgs.nixlore.dev>
In-Reply-To: <300051.patch.65380e038b18@nixpkgs.nixlore.dev>
References: <300051@nixpkgs.nixlore.dev> <300051.patch.65380e038b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300051#discussion_r1564639415
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vd/vdhcoapp/package.nix b/pkgs/by-name/vd/vdhcoapp/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    cp -rf /build/.mozilla/native-messaging-hosts/net.downloadhelper.coapp.json $out/lib/mozilla/native-messaging-hosts/net.downloadhelper.coapp.json
> +    echo "don't forget to add vdhcoapp to programs.firefox.nativeMessagingHosts.packages in your configuration.nix"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Companion application for the Video DownloadHelper browser add-on";
> +    homepage = "https://www.downloadhelper.net/";
> +    license = licenses.gpl2;

```suggestion
    license = licenses.gpl2;
    platforms = lib.platforms.linux;
```
as suggested in https://github.com/NixOS/nixpkgs/pull/300051#issuecomment-2030078101
