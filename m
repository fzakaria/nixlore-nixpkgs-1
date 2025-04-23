From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple-sdk: add hack for C++ issues on `x86_64-darwin`
Date: Wed, 23 Apr 2025 15:19:48 +0000
Message-ID: <397398.rc2056300425@nixpkgs.nixlore.dev>
In-Reply-To: <397398.rc2055279851@nixpkgs.nixlore.dev>
References: <397398@nixpkgs.nixlore.dev> <397398.rc2055279851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397398#discussion_r2056300425
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -88,9 +88,10 @@ let
>        throw "Please add a qtPlatformCross entry for ${plat.config}";
>  
>    # Per https://doc.qt.io/qt-5/macos.html#supported-versions: build SDK = 13.x or 14.x.
> -  # SDK 13.x causes weird linking errors on x86_64-darwin, so use 14.x
> +  # Despite advertising support for the macOS 14 SDK, the build system sets the maximum to 13 and complains
> +  # about 14, so we just use that.

Okay, adjusted to just drop the comment. I’m verifying if the build goes through but obviously it’s very slow going.
