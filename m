From: "arduano" <arduano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpustat: init at 0.1.5
Date: Wed, 13 Mar 2024 23:52:29 +0000
Message-ID: <292338.rc1524042486@nixpkgs.nixlore.dev>
In-Reply-To: <292338.rc1523227925@nixpkgs.nixlore.dev>
References: <292338@nixpkgs.nixlore.dev> <292338.rc1523227925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292338#discussion_r1524042486
X-GitHub-Login: arduano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpustat/package.nix b/pkgs/by-name/gp/gpustat/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +    cp $src/assets/gpustat.desktop $out/share/applications
> +    cp $src/assets/icon_* $out/share/pixmaps
> +  '';
> +
> +  # Wrap the program in a script that sets the LD_LIBRARY_PATH environment variable
> +  # so that it can find the shared libraries it depends on.
> +  # https://github.com/emilk/egui/issues/2486

My thought was that it's generally weird to have to wrap a Rust program in nix, but with egui programs there's an open issue that it needs to have those dependencies in LD_LIBRARY_PATH to work correctly.

This project uses egui btw.

Should I reword it somehow to make that even more clear, or should I just remove it still?
