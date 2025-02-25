From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix modrinth-app for non-GTK
Date: Tue, 25 Feb 2025 10:06:42 +0000
Message-ID: <382436.rc1969449389@nixpkgs.nixlore.dev>
In-Reply-To: <382436.patch.7c3ab3ffbea9@nixpkgs.nixlore.dev>
References: <382436@nixpkgs.nixlore.dev> <382436.patch.7c3ab3ffbea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382436#discussion_r1969449389
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modrinth-app/package.nix b/pkgs/by-name/mo/modrinth-app/package.nix
> @@ -65,6 +67,10 @@ symlinkJoin {
>  
>    postBuild = ''
>      gappsWrapperArgs+=(
> +      # Fix GLib-GIO-ERROR **: No GSettings schemas are installed on the system
> +      --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}"
> +      # Fix GLib-GIO-ERROR **: Settings schema 'org.gtk.Settings.FileChooser' is not installed
> +      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}"

You would usually add the derivations of the missing schemas to `buildInputs`.

I am sketical about `gtk3` being here, as we use wrapGAppsHook4 which should already include `gtk4`.
