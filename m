From: "loco-choco" <loco-choco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basalt-monado: init at 0-unstable-2024-06-21
Date: Sat, 17 Aug 2024 02:07:07 +0000
Message-ID: <295107.rc1720542684@nixpkgs.nixlore.dev>
In-Reply-To: <295107.rc1716839929@nixpkgs.nixlore.dev>
References: <295107@nixpkgs.nixlore.dev> <295107.rc1716839929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295107#discussion_r1720542684
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basalt-monado/package.nix b/pkgs/by-name/ba/basalt-monado/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  postUnpack = ''
> +    rm -r source/thirdparty/basalt-headers
> +    ln -s ${finalAttrs.headers-src} source/thirdparty/basalt-headers
> +  '';
> +
> +  patches = [
> +    ./fixed-cmakes.patch
> +    ./remove-ros.patch

I was looking more into the cmake file and found out that there weren't really needed, so now the patches are removed, but now it compiles some of its dependencies from a git submodule. I tested the main binary and everything seems fine, but if we _must_ build the third party dependencies as derivations, I can look into making these patches look better.
