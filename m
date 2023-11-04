From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qutebrowser: reinit at 3.0.2
Date: Sat, 04 Nov 2023 08:36:53 +0000
Message-ID: <265364.rc1382356360@nixpkgs.nixlore.dev>
In-Reply-To: <265364.rc1382312759@nixpkgs.nixlore.dev>
References: <265364@nixpkgs.nixlore.dev> <265364.rc1382312759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265364#discussion_r1382356360
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -339,5 +339,6 @@ let
>  
>    finalScope = baseScope.overrideScope(final: prev: {
>      qttranslations = bootstrapScope.qttranslations;
> +    qutebrowser = final.callPackage ../../../../applications/networking/browsers/qutebrowser { };

With qutebrowser 3.0 qt6 is recommended and used by default, It makes sense to use it as the default version in the main package, like many other distros do. Qt5 is specifically mentioned as a fallback in the release notes. Also, the qt6 version ships a much newer version of chromium 108 vs 87, thus a better experience by default, is there any specific reasons why you need qt5 qutebrowser at all?
