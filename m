From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] py7zr: init at 0.22.0
Date: Sat, 14 Dec 2024 21:06:15 +0000
Message-ID: <365111.rc1885389107@nixpkgs.nixlore.dev>
In-Reply-To: <365111.rc1885009951@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev> <365111.rc1885009951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111#discussion_r1885389107
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    pypaInstallHook
> +    setuptoolsBuildHook
> +  ];
> +
> +  buildInputs = [ pkgs.zstd ];

Ah, I see why now — there's also zstd in the Python package set which shadows the top-level zstd :( Leave it as `pkgs.zstd` for now
