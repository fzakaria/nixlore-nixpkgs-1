From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meld: avoid -dev paths in runtime closure
Date: Sat, 04 Nov 2023 14:39:50 +0000
Message-ID: <265454.rc1382407525@nixpkgs.nixlore.dev>
In-Reply-To: <265454.rc1382406596@nixpkgs.nixlore.dev>
References: <265454@nixpkgs.nixlore.dev> <265454.rc1382406596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265454#discussion_r1382407525
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/meld/default.nix b/pkgs/applications/version-management/meld/default.nix
> @@ -45,9 +45,12 @@ python3.pkgs.buildPythonApplication rec {
>      gtksourceview4
>      gsettings-desktop-schemas
>      gnome.adwaita-icon-theme
> -  ];
> +  ] ++ (with python3.pkgs; [
> +    pygobject3
> +    pycairo
> +  ]);

Removed `buildInputs` addition and left only `pythonPath`.
