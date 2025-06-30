From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] theia-ide: init at 1.63.200
Date: Mon, 30 Jun 2025 20:20:21 +0000
Message-ID: <421273.rc2175825344@nixpkgs.nixlore.dev>
In-Reply-To: <421273.rc2175692136@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev> <421273.rc2175692136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273#discussion_r2175825344
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/theia/package.nix b/pkgs/by-name/th/theia/package.nix
> @@ -0,0 +1,305 @@
> [...]
> +    makeWrapper
> +    copyDesktopItems
> +
> +    ## Needed for Compiling the native modules
> +    pkg-config
> +    libsecret
> +    xorg.libxkbfile
> +    xorg.libX11

> they don't belong in `nativeBuildInputs`. Consider moving to `buildInputs`

hi!  thanks for taking a look.

i tried removing these & the process fails at `buildPhase` with following error:

```console
$ nix build   # Enable electron-rebuild debug env-var;  Ran in theia dir using flake.nix
$ nix log /nix/store/...-theia-ide-...drv
⠇ Building module: native-keymap, Completed: 3
Package xkbfile was not found in the pkg-config search path.
Perhaps you should add the directory containing `xkbfile.pc'
to the PKG_CONFIG_PATH environment variable
No package 'xkbfile' found
gyp: Call to '${PKG_CONFIG:-pkg-config} x11 xkbfile --libs' returned exit status 1 while in binding.gyp. while trying to load binding.gyp
✖ Rebuild Failed

An unhandled error occurred inside electron-rebuild
node-gyp failed to rebuild '/build/source/node_modules/native-keymap'.
For more information, rerun with the DEBUG environment variable set to "electron-rebuild".

Error: `gyp` failed with exit code: 1

```
