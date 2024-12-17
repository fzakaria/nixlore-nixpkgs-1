From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomsday-engine: init at 2.3.1, doomsday-engine_3: init at 3.0-unstable-2024-01-23
Date: Tue, 17 Dec 2024 13:26:56 +0000
Message-ID: <318552.rc1888518279@nixpkgs.nixlore.dev>
In-Reply-To: <318552.rc1879152014@nixpkgs.nixlore.dev>
References: <318552@nixpkgs.nixlore.dev> <318552.rc1879152014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318552#discussion_r1888518279
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doomsday-engine/package.nix b/pkgs/by-name/do/doomsday-engine/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    (lib.cmakeFeature "DE_PREFIX" (placeholder "out")) # Legacy output prefix
> +  ];
> +
> +  preConfigure = ''
> +    # Doomsday builds PK3 files for these games by default - PK3 files are really just ZIP files,
> +    # whose contents must have a modification date not earlier than 1980.
> +    find doomsday/{apps/client/data,apps/plugins/{doom,heretic,hexen,doom64}/{defs,data}} \
> +      -exec touch -d '1980-01-01T00:00:00Z' {} +

These aren't ZIP files, but are files *used* to build ZIP files (yeah, I don't really understand why the *source* files must be from after 1980, but they have to)
