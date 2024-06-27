From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomsday-engine: init at 2.3.1, doomsday-engine_3: init at 3.0-unstable-2024-01-23
Date: Thu, 27 Jun 2024 12:14:00 +0000
Message-ID: <318552.rc1657030054@nixpkgs.nixlore.dev>
In-Reply-To: <318552@nixpkgs.nixlore.dev>
References: <318552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318552#discussion_r1657030054
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doomsday-engine/generic.nix b/pkgs/by-name/do/doomsday-engine/generic.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ] ++ (drvArgs.buildInputs or [ ]);
> +
> +  preConfigure = ''
> +    # Doomsday builds PK3 files for these games by default - PK3 files are really just ZIP files,
> +    # whose contents must have a modification date not earlier than 1980.
> +    find doomsday/{apps/client/data,${gamekitPath}/{doom,heretic,hexen,doom64}/{defs,data}} \
> +      -exec touch -d '1980-01-01T00:00:00Z' {} +
> +  '' + drvArgs.preConfigure or "";

```suggestion
  '' + drvArgs.preConfigure;
```
