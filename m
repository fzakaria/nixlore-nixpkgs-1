From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] mesa: default to Apple libGL on Darwin
Date: Wed, 21 Feb 2024 15:27:22 +0000
Message-ID: <290421.rc1497788463@nixpkgs.nixlore.dev>
In-Reply-To: <290421.rc1497786409@nixpkgs.nixlore.dev>
References: <290421@nixpkgs.nixlore.dev> <290421.rc1497786409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290421#discussion_r1497788463
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/stubs.nix b/pkgs/development/libraries/mesa/stubs.nix
> @@ -1,50 +1,34 @@
> [...]
> +  version = if stdenv.hostPlatform.isDarwin then "4.1" else libglvnd.version;
>    outputs = [ "out" "dev" ];
>  
> -  # On macOS, libglvnd is not supported, so we just use what mesa
> -  # build. We need to also include OpenGL.framework, and some
> -  # extra tricks to go along with. We add mesa’s libGLX to support
> -  # the X extensions to OpenGL.
> +  # On macOS, libglvnd is not supported, and mesa no longer builds (but it only

It is, in fact, not building on 24.0.1, _again_, which is how we got to this PR in the first place.
