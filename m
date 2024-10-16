From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xrootd: 5.6.6 -> 5.7.1
Date: Wed, 16 Oct 2024 15:46:46 +0000
Message-ID: <345954.rc1803377504@nixpkgs.nixlore.dev>
In-Reply-To: <345954.rc1789304485@nixpkgs.nixlore.dev>
References: <345954@nixpkgs.nixlore.dev> <345954.rc1789304485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345954#discussion_r1803377504
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrootd/package.nix b/pkgs/by-name/xr/xrootd/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +  libxml2,
> +  openssl,
> +  readline,
> +  scitokens-cpp,
> +  systemd,
> +  voms,
> +  zlib,
> +  # If not null, the builder will

The comment is no longer relevant after #241466. The current version would be "If not null, move the default configuration files to `"$etc/etc"` and look for the configuration directory at `externalEtc`. Otherwise, the program will look for the configuration files under `$out/etc`."

I made `xrootd` reference configurations inside `/etc` (or anywhere specified by `externalEtc`) instead of `$out/etc` by default, as it is sensible to place the configuration files in a separate directory instead of rebuilding the package every time the configuration changes. This also makes `xrootd` work out-of-the-box (also) for the FHS environment.

An alternative implementation method is to set `-DCMAKE_INSTALL_DATADIR` directly to `/etc` (or anywhere specified by `externalEtc`). This works only when the package manager installs the default configuration files and not the upstream build system and would fail when the XRootD people decide to generate the configuration files using CMake someday, as some other packages like `voms` do. The current implementation method (moving the default configuration files under `$etc/etc/xrootd` and creating a symbolic link inside `$out/etc` pointing to the path specified by `externalEtc`) works even when the upstream changes their workflow that generates the default configuration files.
