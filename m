From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: init at 0.10.9-unstable-2025-03-11
Date: Sun, 16 Mar 2025 13:31:11 +0000
Message-ID: <389363.rc1997618087@nixpkgs.nixlore.dev>
In-Reply-To: <389363.rc1996864106@nixpkgs.nixlore.dev>
References: <389363@nixpkgs.nixlore.dev> <389363.rc1996864106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389363#discussion_r1997618087
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logseq/package.nix b/pkgs/by-name/lo/logseq/package.nix
> @@ -0,0 +1,286 @@
> [...]
> +    + lib.optionalString stdenv.hostPlatform.isLinux ''
> +      mkdir -p $out/share/logseq
> +      cp -r static/out/*/{locales,resources{,.pak}} $out/share/logseq
> +
> +      makeWrapper ${lib.getExe electron} $out/bin/logseq \
> +          --add-flags $out/share/logseq/resources/app \
> +          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
> +          --set-default LOCAL_GIT_DIRECTORY ${git} \

Yeah I get that. It's a bit sketchy. One can still wrap it by themselves within a few lines of nix in their `configuration.nix` so it's fine.
