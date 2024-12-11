From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomsday-engine: init at 2.3.1, doomsday-engine_3: init at 3.0-unstable-2024-01-23
Date: Wed, 11 Dec 2024 00:51:52 +0000
Message-ID: <318552.rc1879152162@nixpkgs.nixlore.dev>
In-Reply-To: <318552.patch.da612b0b6da3@nixpkgs.nixlore.dev>
References: <318552@nixpkgs.nixlore.dev> <318552.patch.da612b0b6da3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318552#discussion_r1879152162
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doomsday-engine_3/package.nix b/pkgs/by-name/do/doomsday-engine_3/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    (lib.cmakeBool "DE_USE_SYSTEM_GLBINDING" true)
> +  ];
> +
> +  preConfigure = ''
> +    # Doomsday builds PK3 files for these games by default - PK3 files are really just ZIP files,
> +    # whose contents must have a modification date not earlier than 1980.
> +    find doomsday/{apps/client/data,libs/gamekit/libs/{doom,heretic,hexen,doom64}/{defs,data}} \
> +      -exec touch -d '1980-01-01T00:00:00Z' {} +

Ditto
