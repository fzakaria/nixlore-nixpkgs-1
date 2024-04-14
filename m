From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby-terminal: init at 1.0.207
Date: Sun, 14 Apr 2024 05:43:11 +0000
Message-ID: <303924.rc1564482417@nixpkgs.nixlore.dev>
In-Reply-To: <303924@nixpkgs.nixlore.dev>
References: <303924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303924#discussion_r1564482417
X-GitHub-Login: pluiedev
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

`#!/bin/sh` does not always exist. Use `#!/usr/bin/env sh` or `#!/usr/bin/env bash`, as Bash is pretty much required for anything in Nix to work anyway

Also, isn't this just a manual wrapper with a flag applied? I think we can do better than this — just apply `--no-sandbox` on the wrapper for `$out/opt/Tabby/tabby` itself, and then simply symlink `$out/bin/tabby` to `$out/opt/Tabby/tabby`
