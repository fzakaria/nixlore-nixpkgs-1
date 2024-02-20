From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw32 support qtbase
Date: Tue, 20 Feb 2024 01:13:15 +0000
Message-ID: <287077.rc1495130621@nixpkgs.nixlore.dev>
In-Reply-To: <287077.rc1495088381@nixpkgs.nixlore.dev>
References: <287077@nixpkgs.nixlore.dev> <287077.rc1495088381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287077#discussion_r1495130621
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
> @@ -69,47 +69,49 @@ let
> [...]
> -        qttranslations
> -        qtvirtualkeyboard
> -        qtwebchannel
> -        qtwebengine
> -        qtwebsockets
> -        qtwebview
> -      ] ++ lib.optionals (!stdenv.isDarwin) [ qtwayland libglvnd ])) { };
> +      full = callPackage

Please reconsider this one. Commits have been separated between the formatting and adding mingw support. This is what I have done for every merge request mentioned in these issues
https://github.com/NixOS/nixpkgs/issues/274274
https://github.com/NixOS/nixpkgs/issues/272538
