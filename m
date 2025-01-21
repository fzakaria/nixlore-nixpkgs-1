From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: Fix Qt support
Date: Tue, 21 Jan 2025 06:11:58 +0000
Message-ID: <375279.rc1923123656@nixpkgs.nixlore.dev>
In-Reply-To: <375279.patch.ad370bf1906d@nixpkgs.nixlore.dev>
References: <375279@nixpkgs.nixlore.dev> <375279.patch.ad370bf1906d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375279#discussion_r1923123656
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
> @@ -243,6 +248,9 @@ let
>  
>        # "--simulate-outdated-no-au" disables auto updates and browser outdated popup
>        makeWrapper "$out/share/google/$appname/google-$appname" "$exe" \
> +        --set QT_PLUGIN_PATH  "${qt6.qtbase}/lib/qt-6/plugins" \

These should really all be `--prefix`.
