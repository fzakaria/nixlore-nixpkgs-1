From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.133.7 -> 0.134.4
Date: Fri, 10 May 2024 14:02:33 +0000
Message-ID: <310202.rc1596795971@nixpkgs.nixlore.dev>
In-Reply-To: <310202.patch.e78520ec6bf9@nixpkgs.nixlore.dev>
References: <310202@nixpkgs.nixlore.dev> <310202.patch.e78520ec6bf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310202#discussion_r1596795971
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -137,50 +136,11 @@ rustPlatform.buildRustPackage rec {
>  
>    postInstall = ''
>      mv $out/bin/Zed $out/bin/zed
> -    install -D ${src}/crates/zed/resources/app-icon@2x.png $out/share/icons/hicolor/1024x1024@2x/apps/Zed.png
> -    install -D ${src}/crates/zed/resources/app-icon.png $out/share/icons/hicolor/512x512/apps/Zed.png
> +    install -D ${src}/crates/zed/resources/app-icon@2x.png $out/share/icons/hicolor/1024x1024@2x/apps/zed.png
> +    install -D ${src}/crates/zed/resources/app-icon.png $out/share/icons/hicolor/512x512/apps/zed.png
> +    install -Dm644 ${src}/crates/zed/resources/zed.desktop -t $out/share/applications/dev.zed.Zed.desktop

Something went wrong with the desktop file install location...
```
$ ls --tree result
result ⇒ /nix/store/yymqkjsc84d3bk4bfn3zrz99c687y989-zed-0.134.4
├── bin
│   └── zed
└── share
    ├── applications
    │   └── dev.zed.Zed.desktop
    │       └── zed.desktop
```
