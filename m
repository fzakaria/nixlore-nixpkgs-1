From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] highscore: init at 0-unstable-2026-01-01
Date: Fri, 02 Jan 2026 17:12:37 +0000
Message-ID: <368431.rc2658090953@nixpkgs.nixlore.dev>
In-Reply-To: <368431.patch.ae4fd750b967@nixpkgs.nixlore.dev>
References: <368431@nixpkgs.nixlore.dev> <368431.patch.ae4fd750b967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368431#discussion_r2658090953
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/highscore-blastem/package.nix b/pkgs/by-name/hi/highscore-blastem/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    libhighscore
> +  ];
> +
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error=maybe-uninitialized";

Maybe use `-Dc_args=` in `mesonFlags` instead, as per https://github.com/NixOS/nixpkgs/issues/79303?
