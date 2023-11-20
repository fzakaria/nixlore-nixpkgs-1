From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyqt6: 6.5.2 -> 6.6.0
Date: Mon, 20 Nov 2023 21:15:27 +0000
Message-ID: <264877.rc1399754397@nixpkgs.nixlore.dev>
In-Reply-To: <264877@nixpkgs.nixlore.dev>
References: <264877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264877#discussion_r1399754397
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ffado/default.nix b/pkgs/os-specific/linux/ffado/default.nix
> @@ -49,17 +50,16 @@ mkDerivation rec {
>      pkg-config
>      which
>      python
> -    pyqt5
>      wrapQtAppsHook
> -  ];
> +  ] ++ lib.optional withMixer pyqt5;

Should `wrapQtAppsHook` also only be included when `withMixer` is enabled?

I doubt it matters much, but I figured I would ask to double check if that was desired
