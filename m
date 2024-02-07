From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krita: wrap with plugins, krita-plugin-gmic init at 3.2.4.1
Date: Wed, 07 Feb 2024 17:23:54 +0000
Message-ID: <285177.rc1481835793@nixpkgs.nixlore.dev>
In-Reply-To: <285177.rc1481785071@nixpkgs.nixlore.dev>
References: <285177@nixpkgs.nixlore.dev> <285177.rc1481785071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285177#discussion_r1481835793
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krita/wrapper.nix b/pkgs/applications/graphics/krita/wrapper.nix
> @@ -0,0 +1,26 @@
> +{ callPackage
> +, symlinkJoin
> +, makeWrapper
> +, krita-unwrapped
> +, krita-plugin-gmic
> +, plugins ? [

The plugin comes by default in the flatpak and appimage versions, so I went with that. 

I realize it's easier to add plugins outside of those packaging formats, but it didn't feel right to leave users with a partially functioning program by default. 

Also, gmic used to be included by default in nixpkgs' krita before v5 IIRC.
