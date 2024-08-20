From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/streamcontroller: init, streamcontroller: init at 1.5.0-beta.6-unstable-2024-08-13, pythonPackages.usb-monitor: init at 1.21
Date: Tue, 20 Aug 2024 11:56:52 +0000
Message-ID: <335545.rc1723187187@nixpkgs.nixlore.dev>
In-Reply-To: <335545.patch.d1d8d02beace@nixpkgs.nixlore.dev>
References: <335545@nixpkgs.nixlore.dev> <335545.patch.d1d8d02beace@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335545#discussion_r1723187187
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/streamcontroller/package.nix b/pkgs/by-name/st/streamcontroller/package.nix
> @@ -0,0 +1,218 @@
> [...]
> +      gobject-introspection
> +      libadwaita
> +      libportal
> +      libportal-gtk4
> +      xdg-desktop-portal
> +      xdg-desktop-portal-gtk
> +    ]
> +    ++ (with python3Packages; [

I do not know what upstream is doing here but that list seems to include also peer dependencies which is unnecessary. If they would provide a proper python package this could be easily fixed but they only generate a gigantic and pinned requirements.txt and this monster of a dependency list https://github.com/StreamController/StreamController/blob/main/pypi-requirements.yaml#L8-L21
