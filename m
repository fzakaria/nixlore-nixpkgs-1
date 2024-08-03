From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neatvnc: 0.8.0 -> 0.8.1
Date: Sat, 03 Aug 2024 19:55:15 +0000
Message-ID: <332004.rc1702868861@nixpkgs.nixlore.dev>
In-Reply-To: <332004.rc1702817969@nixpkgs.nixlore.dev>
References: <332004@nixpkgs.nixlore.dev> <332004.rc1702817969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332004#discussion_r1702868861
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
> @@ -27,10 +27,10 @@ stdenv.mkDerivation rec {
> [...]
> 
>    postPatch = ''
> -    # raise neatvnc version bound to 0.8.0
> +    # raise neatvnc version bound to < 0.9.0
>      # https://gitlab.freedesktop.org/wayland/weston/-/issues/890
>      substituteInPlace libweston/backend-vnc/meson.build \
> -      --replace-fail "'neatvnc', version: ['>= 0.7.0', '< 0.8.0']" "'neatvnc', version: ['>= 0.7.0', '<= 0.8.0']"
> +      --replace-fail "'neatvnc', version: ['>= 0.7.0', '< 0.8.0']" "'neatvnc', version: ['>= 0.7.0', '< 0.9.0']"

Oh, I was misreading and thought we were upgrading to 0.9.0.  Never mind. :)
