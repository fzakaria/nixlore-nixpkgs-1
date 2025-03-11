From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cosmic-settings: 1.0.0-alpha.1 -> 1.0.0-alpha.6
Date: Tue, 11 Mar 2025 10:51:50 +0000
Message-ID: <386420.rc1988962158@nixpkgs.nixlore.dev>
In-Reply-To: <386420.patch.b00b9d88ac2c@nixpkgs.nixlore.dev>
References: <386420@nixpkgs.nixlore.dev> <386420.patch.b00b9d88ac2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386420#discussion_r1988962158
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-settings/package.nix b/pkgs/by-name/co/cosmic-settings/package.nix
> @@ -70,6 +71,8 @@ rustPlatform.buildRustPackage rec {
>  
>    preFixup = ''
>      libcosmicAppWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ cosmic-randr ]})
> +    libcosmicAppWrapperArgs+=(--set-default X11_BASE_RULES_XML ${xkeyboard_config}/share/X11/xkb/rules/base.xml)
> +    libcosmicAppWrapperArgs+=(--set-default X11_BASE_EXTRA_RULES_XML ${xkeyboard_config}/share/X11/xkb/rules/extra.xml)

We could combine this into one
