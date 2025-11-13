From: "leguteape" <leguteape@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flif: init at 0.4; wuimg: init at 1.3
Date: Thu, 13 Nov 2025 11:02:10 +0000
Message-ID: <412656.rc2522996399@nixpkgs.nixlore.dev>
In-Reply-To: <412656.rc2521544303@nixpkgs.nixlore.dev>
References: <412656@nixpkgs.nixlore.dev> <412656.rc2521544303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412656#discussion_r2522996399
X-GitHub-Login: leguteape
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flif/package.nix b/pkgs/by-name/fl/flif/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ libpng ];
> +
> +  # Enable lto with parallel compilation
> +  env.CXXFLAGS = "-flto=auto";
> +
> +  postUnpack = ''

Its been a few months since I wrote this, but I think the `configure.py` script in the project root does not work well. So, I changed the `sourceRoot` to the `src` sub-dir to directly use the `Makefile` in there.
