From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Wed, 03 Apr 2024 22:39:38 +0000
Message-ID: <284010.c2035727433@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-2035727433
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you grabbed the original version of the desktop item snippet, which hardcodes the full executable path and is missing the "inode/directory" mime type rather than the fixed version. Nevertheless, the build passes fine on my end:
```
$ nix build github:GaetanLepage/nixpkgs/zed#zed-editor
$ tree result
result
├── bin
│   ├── zed -> zed-stable
│   └── zed-stable
└── share
    ├── applications
    │   └── Zed.desktop
    └── icons
        └── hicolor
            ├── 1024x1024@2x
            │   └── apps
            │       └── Zed.png
            └── 512x512
                └── apps
                    └── Zed.png
```
