From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-ttf: init at 3.2.0, maintainers: add charain
Date: Sun, 16 Mar 2025 08:25:02 +0000
Message-ID: <390310.rc1997526838@nixpkgs.nixlore.dev>
In-Reply-To: <390310.patch.27dfabde2abc@nixpkgs.nixlore.dev>
References: <390310@nixpkgs.nixlore.dev> <390310.patch.27dfabde2abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390310#discussion_r1997526838
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-ttf/package.nix b/pkgs/by-name/sd/sdl3-ttf/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    (lib.cmakeBool "SDLTTF_PLUTOSVG" false)
> +  ];
> +
> +  # fix .pc file path
> +  postInstall = ''
> +    substituteInPlace $lib/lib/pkgconfig/sdl3-ttf.pc \
> +      --replace '//nix/store' '/nix/store'
> +  '';

This doesn't work, the .pc file is still incorrect. This is an upstream problem that was fixed in https://github.com/libsdl-org/SDL_ttf/commit/ad2ffa825d4535ddfb57861a7e33dff4a9bc6a94 so you have to either fetch it as a patch or wait for release.
