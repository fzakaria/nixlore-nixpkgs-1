From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librum: init at 0.12.1
Date: Sun, 10 Mar 2024 08:53:31 +0000
Message-ID: <293031.rc1518796290@nixpkgs.nixlore.dev>
In-Reply-To: <293031.rc1518794978@nixpkgs.nixlore.dev>
References: <293031@nixpkgs.nixlore.dev> <293031.rc1518794978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293031#discussion_r1518796290
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librum/package.nix b/pkgs/by-name/li/librum/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    })
> +  ];
> +
> +  nativeBuildInputs = [
> +    cmake
> +    qt6.qttools
> +    qt6.wrapQtAppsHook
> +  ];

Result is:
```
$ tree result
result
├── Applications
│   └── Librum.app
│       └── Contents
│           ├── Info.plist
│           ├── MacOS
│           │   └── Librum -> ../../../../bin/librum
│           └── Resources
│               └── librum.icns
├── bin
│   └── librum
├── lib
│   ├── libadapters.dylib
│   ├── libapplication.dylib
│   ├── libdomain.dylib
│   ├── libinfrastructure.dylib
│   └── libpresentation.dylib
└── share
    ├── applications
    │   └── librum.desktop
    └── pixmaps
        └── librum.svg
```
