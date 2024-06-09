From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syshud: init at 0-unstable-2024-06-20
Date: Sun, 09 Jun 2024 06:21:18 +0000
Message-ID: <318440.rc1632182412@nixpkgs.nixlore.dev>
In-Reply-To: <318440.rc1632174740@nixpkgs.nixlore.dev>
References: <318440@nixpkgs.nixlore.dev> <318440.rc1632174740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318440#discussion_r1632182412
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysvol/package.nix b/pkgs/by-name/sy/sysvol/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    rev = "56d7dcda4b246e71b2c6d29cbb2315bddf446032";
> +    hash = "sha256-WOcy2R0El1vl57Zimb7Hoh9XYTnH/zJS1n+gcaTU4V8=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace-fail 'pkg-config' ''${PKG_CONFIG}
> +  '';

this is needed when cross compiling (where we can end up with multiple pkg-config's in play -- one for the build machine and one for the host machine -- and the unflavored `pkg-config` isn't put on PATH), e.g. `pkgsCross.aarch64-multiplatform.sysvol`. unfortunately a bit difficult to reproduce atm since one of sysvol's dependencies doesn't cross compile on master -- you'd have to cherry-pick [this](https://github.com/NixOS/nixpkgs/pull/306407) to build it.
