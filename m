From: "ChocolateLoverRaj" <ChocolateLoverRaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby-terminal: init at 1.0.207
Date: Sun, 14 Apr 2024 15:45:30 +0000
Message-ID: <303924.rc1564783656@nixpkgs.nixlore.dev>
In-Reply-To: <303924.rc1564482868@nixpkgs.nixlore.dev>
References: <303924@nixpkgs.nixlore.dev> <303924.rc1564482868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303924#discussion_r1564783656
X-GitHub-Login: ChocolateLoverRaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/tabby/default.nix b/pkgs/applications/terminal-emulators/tabby/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    mkdir -p $out/{opt,bin}
> +    cp -r opt $out
> +    wrapProgram "$out/opt/Tabby/tabby" --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations}}" --set LD_LIBRARY_PATH=${lib.makeLibraryPath buildInputs}
> +    cp -r usr/* $out
> +
> +    cat > $out/bin/tabby << END
> +    #!/bin/sh
> +    '$out/opt/Tabby/tabby' --no-sandbox $@

Idk what it does, but that's what the official Tabby deb has
