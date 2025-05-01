From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Thu, 01 May 2025 17:13:41 +0000
Message-ID: <374302.rc2070540841@nixpkgs.nixlore.dev>
In-Reply-To: <374302.rc2070508852@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.rc2070508852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2070540841
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vala-panel-appmenu/package.nix b/pkgs/by-name/va/vala-panel-appmenu/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +# single combination to be build by hydra
> +{
> +  lib,
> +  budgie-desktop,
> +  fetchFromGitLab,
> +  glib,
> +  gobject-introspection,
> +  gtk2,

Upstream docs do mention "gtk2 support": https://github.com/rilian-la-te/vala-panel-appmenu/blob/master/subprojects/appmenu-gtk-module

> **REQUIRED DEPENDENCES**
> 
> *All:*
>  * GLib (>= 2.50.0)
>  * GTK+ (>= 3.22.0)
> 
> *GTK2 Support*
>  * GTK+ (>= 2.24.0)
> 
> *Demos*
>  * valac (>= 0.24.0)

But I don't think it's worth it to compile with gtk2 support, as it will probably end up unused.
