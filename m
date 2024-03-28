From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlx-overlay-s: init at 0.3.2
Date: Thu, 28 Mar 2024 23:00:24 +0000
Message-ID: <292657.rc1543820292@nixpkgs.nixlore.dev>
In-Reply-To: <292657.rc1542168692@nixpkgs.nixlore.dev>
References: <292657@nixpkgs.nixlore.dev> <292657.rc1542168692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292657#discussion_r1543820292
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wlx-overlay-s/package.nix b/pkgs/by-name/wl/wlx-overlay-s/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +      --replace '"pactl"' '"${lib.getExe' pulseaudio "pactl"}"'
> +
> +    # TODO: src/res/keyboard.yaml references 'whisper_stt'
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/wlx-overlay-s \
> +      --prefix LD_LIBRARY_PATH : ${

So using patchelf seems to work well here. I am not sure if there are more dynamic libraries out there depending on the environment, as I have only tested on Wayland myself.

I can imagine that `libxkbcommon-x11.so` or some X libraries are needed here too
