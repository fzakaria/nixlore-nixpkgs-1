From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] qt5: fix cross
Date: Fri, 03 Nov 2023 06:10:06 +0000
Message-ID: <264965.rc1381190539@nixpkgs.nixlore.dev>
In-Reply-To: <264965.rc1381142110@nixpkgs.nixlore.dev>
References: <264965@nixpkgs.nixlore.dev> <264965.rc1381142110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264965#discussion_r1381190539
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -356,5 +356,8 @@ let
>  
>    finalScope = baseScope.overrideScope(final: prev: {
>      qttranslations = bootstrapScope.qttranslations;
> +    qutebrowser = final.callPackage ../../../../applications/networking/browsers/qutebrowser {
> +      inherit (final) qtbase qtwebengine wrapQtAppsHook qtwayland;

11bb9d3d3b50
