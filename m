From: "Djabx" <Djabx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwerty-fr: fix xbd support.
Date: Fri, 14 Feb 2025 10:27:57 +0000
Message-ID: <381998.rc1955914961@nixpkgs.nixlore.dev>
In-Reply-To: <381998.rc1955897593@nixpkgs.nixlore.dev>
References: <381998@nixpkgs.nixlore.dev> <381998.rc1955897593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381998#discussion_r1955914961
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qw/qwerty-fr/package.nix b/pkgs/by-name/qw/qwerty-fr/package.nix
> @@ -15,9 +16,38 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>      cp $src/linux/us_qwerty-fr $out/share/X11/xkb/symbols
> +
> +    mkdir -p $out/share/X11/xkb/rules
> +    cp $rules_lst $out/share/X11/xkb/rules
> +    cp $rules_xml $out/share/X11/xkb/rules
> +    cd $out/share/X11/xkb/rules
> +    ln -s evdev.lst base.lst
> +    ln -s evdev.xml base.xml

Fix.
