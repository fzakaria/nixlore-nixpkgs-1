From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: fix could not find the Qt platform plugin xcb/wayland
Date: Thu, 15 May 2025 11:11:53 +0000
Message-ID: <406915.rc2090926713@nixpkgs.nixlore.dev>
In-Reply-To: <406915.patch.60e60c3ff71c@nixpkgs.nixlore.dev>
References: <406915@nixpkgs.nixlore.dev> <406915.patch.60e60c3ff71c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406915#discussion_r2090926713
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
> @@ -219,6 +221,7 @@ stdenv.mkDerivation rec {
>          --set-default FONTCONFIG_PATH "${fontconfig.out}/etc/fonts" \
>          --suffix XDG_DATA_DIRS : ${gtk3}/share/gsettings-schemas/${gtk3.name}/ \
>          --prefix PATH : ${coreutils}/bin \
> +        ''${qtWrapperArgs[@]} \

Also `dontWrapQtApps = true`?
