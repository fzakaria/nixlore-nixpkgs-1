From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: 3.119.3 -> 3.122.5, use appimage
Date: Thu, 18 Jan 2024 09:37:52 +0000
Message-ID: <278953.rc1457174836@nixpkgs.nixlore.dev>
In-Reply-To: <278953.patch.14aefb6fbd9f@nixpkgs.nixlore.dev>
References: <278953@nixpkgs.nixlore.dev> <278953.patch.14aefb6fbd9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278953#discussion_r1457174836
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix b/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix
> @@ -1,61 +1,37 @@
> [...]
> -
> -    makeWrapper ${electron}/bin/electron \
> -      $out/bin/tutanota-desktop \
> -      --add-flags $out/share/tutanota-desktop/resources/app.asar \
> -      --run "mkdir -p /tmp/tutanota" \
> -      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libsecret stdenv.cc.cc.lib ]}
> +      install -Dm 444 ${appimageContents}/tutanota-desktop.desktop -t $out/share/applications
> +      install -Dm 444 ${appimageContents}/tutanota-desktop.png $out/share/pixmaps

```suggestion
      install -Dm 444 ${appimageContents}/tutanota-desktop.png -t $out/share/pixmaps
```
