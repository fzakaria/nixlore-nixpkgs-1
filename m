From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdicom: init at 1.0.5
Date: Tue, 12 Dec 2023 07:35:35 +0000
Message-ID: <263214.rc1423554976@nixpkgs.nixlore.dev>
In-Reply-To: <263214.rc1406390317@nixpkgs.nixlore.dev>
References: <263214@nixpkgs.nixlore.dev> <263214.rc1406390317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263214#discussion_r1423554976
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdicom/default.nix b/pkgs/development/libraries/libdicom/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  buildInputs = [ uthash ];
> +
> +  nativeBuildInputs = [ meson ninja cmake pkg-config ];
> +
> +  mesonBuildType = "release";
> +
> +  mesonFlags = [ "-Dtests=false" ];

It happens with you use `pkgCross`. I noticed you don't set `doCheck`, but when my suggestions are applied then this works:

```
nix-repl> libdicom.mesonFlags                                 
[ ]

nix-repl> pkgsCross.aarch64-multiplatform.libdicom.mesonFlags
[ "--cross-file=/nix/store/xvvrwznyp55hlq33m4hfighkbzvbqw9s-cross-file.conf" "-Dtests=false" ]
```
