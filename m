From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: 1.13.1 -> 2.0.7
Date: Sun, 13 Apr 2025 03:08:56 +0000
Message-ID: <397827.rc2040878010@nixpkgs.nixlore.dev>
In-Reply-To: <397827.patch.cf15a7a00410@nixpkgs.nixlore.dev>
References: <397827@nixpkgs.nixlore.dev> <397827.patch.cf15a7a00410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397827#discussion_r2040878010
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teams-for-linux/package.nix b/pkgs/by-name/te/teams-for-linux/package.nix
> @@ -39,21 +40,31 @@ buildNpmPackage rec {
> [...]
> +      cp -r ${electron_35.dist} electron-dist
> +      chmod -R u+w electron-dist
> +    ''
> +    # Electron builder complains about symlink in electron-dist
> +    + lib.optionalString stdenv.hostPlatform.isLinux ''
> +      rm electron-dist/libvulkan.so.1
> +      cp ${lib.getLib vulkan-loader}/lib/libvulkan.so.1 electron-dist
> +    ''

Really don't like this... but not sure of an alternative.
