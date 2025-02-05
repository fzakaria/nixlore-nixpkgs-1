From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: add pipewire gstreame plugin
Date: Wed, 05 Feb 2025 21:42:53 +0000
Message-ID: <379587.rc1943699561@nixpkgs.nixlore.dev>
In-Reply-To: <379587.patch.2f05c58320ac@nixpkgs.nixlore.dev>
References: <379587@nixpkgs.nixlore.dev> <379587.patch.2f05c58320ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379587#discussion_r1943699561
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
> @@ -206,6 +207,12 @@ flutter319.buildFlutterApplication rec {
>      cp ../res/scalable.svg $out/share/icons/hicolor/scalable/apps/rustdesk.svg
>    '';
>  
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "${pipewire}/lib/gstreamer-1.0"

This should be handled by wrapGAppsHook automatically if you add pipewire to buildInputs?
