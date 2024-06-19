From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] mesa: default to Apple libGL on Darwin
Date: Wed, 19 Jun 2024 13:23:50 +0000
Message-ID: <290421.rc1646198398@nixpkgs.nixlore.dev>
In-Reply-To: <290421.patch.eb5462aed2f6@nixpkgs.nixlore.dev>
References: <290421@nixpkgs.nixlore.dev> <290421.patch.eb5462aed2f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290421#discussion_r1646198398
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/stubs.nix b/pkgs/development/libraries/mesa/stubs.nix
> @@ -1,50 +1,37 @@
> [...]
> -  # On macOS, libglvnd is not supported, so we just use what mesa
> -  # build. We need to also include OpenGL.framework, and some
> -  # extra tricks to go along with. We add mesa’s libGLX to support
> -  # the X extensions to OpenGL.
> +  # On macOS, libglvnd is not supported, and mesa no longer builds (but it only
> +  # provided a software renderer anyway). Provide the OpenGL framework as well
> +  # as a pkg-config file for OpenGL.framework.
> +  # GLX is not supported nor is OpenGL ES.

Mesa’s GLX support does build again now thanks to your own PR, so this comment should probably be softened.
