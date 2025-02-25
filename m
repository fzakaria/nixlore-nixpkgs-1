From: "luna-spirito" <luna-spirito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix modrinth-app for non-GTK
Date: Tue, 25 Feb 2025 11:47:44 +0000
Message-ID: <382436.rc1969607639@nixpkgs.nixlore.dev>
In-Reply-To: <382436.rc1969449389@nixpkgs.nixlore.dev>
References: <382436@nixpkgs.nixlore.dev> <382436.rc1969449389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382436#discussion_r1969607639
X-GitHub-Login: luna-spirito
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

I banged my head a lot here.
Tried many things.
I came to the conclusion that buildInputs doesn't work because of symlinkJoin, but maybe I am stupid and just wasted 2 hours of my time for nothing.
