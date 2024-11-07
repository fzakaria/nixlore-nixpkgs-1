From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-pass: fix missing tray icon
Date: Thu, 07 Nov 2024 17:24:37 +0000
Message-ID: <354181.rc1833093456@nixpkgs.nixlore.dev>
In-Reply-To: <354181.patch.aa3ca218252d@nixpkgs.nixlore.dev>
References: <354181@nixpkgs.nixlore.dev> <354181.patch.aa3ca218252d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354181#discussion_r1833093456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-pass/package.nix b/pkgs/by-name/pr/proton-pass/package.nix
> @@ -25,21 +25,26 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>        --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
>        --set-default ELECTRON_IS_DEV 0 \
>        --inherit-argv0
>    '';
>  
> +  postFixup = ''
> +    substituteInPlace $out/share/applications/proton-pass.desktop \
> +      --replace-fail "Exec=proton-pass %U" "Exec=$out/bin/proton-pass %U"

Actually we don't want to do this because some desktops cache those files and then start the old version. Also there was recently a tree wide PR removing many of those.
