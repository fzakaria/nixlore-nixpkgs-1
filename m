From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Sat, 17 Feb 2024 17:16:42 +0000
Message-ID: <288841.rc1493371809@nixpkgs.nixlore.dev>
In-Reply-To: <288841.patch.c3083158d345@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev> <288841.patch.c3083158d345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#discussion_r1493371809
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/inochi2d/default.nix b/pkgs/applications/misc/inochi2d/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +
> +      substituteInPlace $DUB_DEPS/i2d-imgui/dub.sdl \
> +          --replace-fail 'libs "sdl2"' 'libs "SDL2"'
> +
> +      cp -r --no-preserve=all ${cimgui-src}/* $DUB_DEPS/i2d-imgui/deps/cimgui
> +      sed -i $DUB_DEPS/i2d-imgui/deps/CMakeLists.txt \
> +          -e '/PullSubmodules/d' \
> +          -e 's/''${cimgui_SUBMOD_DIR}/cimgui/g'

I'd prefer one substituteInPlace and then a deletion to get the fail behaviour.
