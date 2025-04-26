From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shottr: init at 1.8.1
Date: Sat, 26 Apr 2025 18:35:53 +0000
Message-ID: <375010.rc2061538618@nixpkgs.nixlore.dev>
In-Reply-To: <375010.rc2061530650@nixpkgs.nixlore.dev>
References: <375010@nixpkgs.nixlore.dev> <375010.rc2061530650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375010#discussion_r2061538618
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shottr/package.nix b/pkgs/by-name/sh/shottr/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  sourceRoot = ".";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/Applications"
> +    cp -R Shottr.app "$out/Applications"

How so? `Shottr.app` is a directory

```
$ tree -L 3 Shottr.app/ | pbcopy

Shottr.app/
└── Contents
    ├── _CodeSignature
    │   └── CodeResources
    ├── CodeResources
    ├── embedded.provisionprofile
    ├── Info.plist
    ├── Library
    │   └── LoginItems
    ├── MacOS
    │   └── Shottr
    ├── PkgInfo
    └── Resources
        ├── Assets.car
        ├── Base.lproj
        ├── Credits.rtf
        ├── KeyboardShortcuts_KeyboardShortcuts.bundle
        ├── Library.storyboardc
        ├── Pin.storyboardc
        ├── Preferences.storyboardc
        └── Preview.storyboardc

13 directories, 8 files
```
