From: "kenshineto" <kenshineto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unofficial-homestuck-collection: init at 2.7.2
Date: Wed, 24 Sep 2025 19:01:14 +0000
Message-ID: <395534.rc2376778800@nixpkgs.nixlore.dev>
In-Reply-To: <395534.rc2373423900@nixpkgs.nixlore.dev>
References: <395534@nixpkgs.nixlore.dev> <395534.rc2373423900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395534#discussion_r2376778800
X-GitHub-Login: kenshineto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unofficial-homestuck-collection/package.nix b/pkgs/by-name/un/unofficial-homestuck-collection/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    # setup yarn
> +    fixup-yarn-lock yarn.lock
> +    yarn config --offline set ignore-engines true
> +    yarn config --offline set yarn-offline-mirror $offlineCache
> +    yarn install --offline --frozen-lockfile --ignore-scripts --no-progress
> +    patchShebangs node_modules
> +
> +    # fixup node_modules

They are not dead symlinks instead are scripts that try to install old dependencies that we do not want. 
- PhantomJS prebuilt is not used and this was corroborated by Gio the maintainer of UHC.
- The electron install script wants electron 9, but we want to use the election in nixpkgs. This version of electron is old enough that ELECTRON_SKIP_BINARY_DOWNLOAD doesn't work.

I did try rm'ing these files but they were just put back by electron builder.
