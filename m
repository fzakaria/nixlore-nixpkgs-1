From: "ChocolateLoverRaj" <ChocolateLoverRaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby-terminal: init at 1.0.207
Date: Sun, 14 Apr 2024 15:44:54 +0000
Message-ID: <303924.rc1564783455@nixpkgs.nixlore.dev>
In-Reply-To: <303924.rc1564482417@nixpkgs.nixlore.dev>
References: <303924@nixpkgs.nixlore.dev> <303924.rc1564482417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303924#discussion_r1564783455
X-GitHub-Login: ChocolateLoverRaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/tabby/default.nix b/pkgs/applications/terminal-emulators/tabby/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $out/{opt,bin}
> +    cp -r opt $out
> +    wrapProgram "$out/opt/Tabby/tabby" --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations}}" --set LD_LIBRARY_PATH=${lib.makeLibraryPath buildInputs}
> +    cp -r usr/* $out
> +
> +    cat > $out/bin/tabby << END
> +    #!/bin/sh

About the flag applied - I just looked at what the deb from Tabby did and copied the same thing. The Tabby deb does create a file in `/usr/bin` that is basically a wrapper to `/opt/Tabby/tabby` with the flag applied.

Idk what `--no-sandbox` does, but that's what the Tabby deb contains. I'm open to moving the `--no-sandbox` flag to be built-in to `/opt/Tabby/tabby` instead of in the file in `/bin` and Desktop file.
