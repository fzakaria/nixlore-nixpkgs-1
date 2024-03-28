From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlx-overlay-s: init at 0.3.2
Date: Thu, 28 Mar 2024 00:08:04 +0000
Message-ID: <292657.rc1542168692@nixpkgs.nixlore.dev>
In-Reply-To: <292657.patch.0ac3540c1215@nixpkgs.nixlore.dev>
References: <292657@nixpkgs.nixlore.dev> <292657.patch.0ac3540c1215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292657#discussion_r1542168692
X-GitHub-Login: SuperSandro2000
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

Did you try doing this with patchelf?
