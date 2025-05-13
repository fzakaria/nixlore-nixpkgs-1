From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-cmake: add updateScript, 4.1.1 -> 4.2.0
Date: Tue, 13 May 2025 13:06:00 +0000
Message-ID: <404235.rc2086784213@nixpkgs.nixlore.dev>
In-Reply-To: <404235.rc2085731252@nixpkgs.nixlore.dev>
References: <404235@nixpkgs.nixlore.dev> <404235.rc2085731252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404235#discussion_r2086784213
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
> @@ -25,6 +31,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # 98% tests passed, 1 tests failed out of 44
> +  # 44 - c_child_requires_c_nodep (Failed)
> +  #
> +  # Package gz-c_child_private was not found in the pkg-config search path.
> +  # Perhaps you should add the directory containing `gz-c_child_private.pc'
> +  # to the PKG_CONFIG_PATH environment variable
> +  # No package 'gz-c_child_private' found
> +  doCheck = false;

fixed (at least for aarch64-darwin) in #406744. I don't have a x86_64-darwin to check
