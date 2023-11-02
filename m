From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] qt5: fix cross
Date: Thu, 02 Nov 2023 08:09:44 +0000
Message-ID: <264965.rc1379726114@nixpkgs.nixlore.dev>
In-Reply-To: <264965.patch.c8c7a452bb35@nixpkgs.nixlore.dev>
References: <264965@nixpkgs.nixlore.dev> <264965.patch.c8c7a452bb35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264965#discussion_r1379726114
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtwebengine/default.nix b/pkgs/development/python-modules/pyqtwebengine/default.nix
> @@ -44,8 +46,17 @@ in buildPythonPackage rec {
>      qtbase
>      qtsvg
>      qtwebengine
> +    qtwebchannel
> +    qtdeclarative
>    ];
>  
> +  # TODO: figure out why the env hooks aren't adding these inclusions automatically

Only the `/include` is added , not any sub paths IIRC

Many of the includes in https://github.com/search?q=%2F%23Include.%2BQtWebChannel%2F&type=code have a / so I don't know if they're supposed to be added to it.
