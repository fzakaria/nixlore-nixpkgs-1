From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] tacentview: init at 1.0.46
Date: Mon, 23 Sep 2024 22:07:53 +0000
Message-ID: <341239.rc1772287350@nixpkgs.nixlore.dev>
In-Reply-To: <341239.rc1770741749@nixpkgs.nixlore.dev>
References: <341239@nixpkgs.nixlore.dev> <341239.rc1770741749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341239#discussion_r1772287350
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tacentview/package.nix b/pkgs/by-name/ta/tacentview/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    xorg.libX11
> +    xorg.libxcb
> +    zenity
> +  ];
> +
> +  cmakeFlags = [
> +    "-DFETCHCONTENT_SOURCE_DIR_TACENT=${tacent.src}"
> +    "-DPACKAGE_NIX=True"

A simple `rg --type=nix cmakeBool` returns more than 400 results in `pkgs/by-name`.
Further, `lib.cmake*` functions type-checks their arguments.
