From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lm4flash: init at 0.1.3
Date: Mon, 30 Dec 2024 13:58:38 +0000
Message-ID: <369386.rc1899562819@nixpkgs.nixlore.dev>
In-Reply-To: <369386.patch.a1210cfcaa12@nixpkgs.nixlore.dev>
References: <369386@nixpkgs.nixlore.dev> <369386.patch.a1210cfcaa12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369386#discussion_r1899562819
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lm4flash/package.nix b/pkgs/by-name/lm/lm4flash/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-ZjuCH/XjQEgg6KHAvb95/BkAy+C2OdbtBb/i6K30+uo=";
> +  };
> +  sourceRoot = "${src.name}/lm4flash";
> +  buildInputs = [
> +    libusb1
> +    pkg-config
> +  ];

Dependencies should be separated into categories based on when they are supposed be used by the program.
Build-time only stuff goes into `nativeBuildInputs` and runtime stuff usually goes into `buildInputs`.

This distinction is needed when cross compiling programs, but it's useful in other ways too.

By default there is no difference between the `nativeBuildInputs` and `buildInputs`, but if you set `strictDeps = true` (which is recommended as a default nowadays) they will do separate things:

Programs listed in `nativeBuildInputs` will be put into the `PATH`, while programs listed in `buildInputs` will be able to be linked to and be `#include`-ed.

```suggestion

  strictDeps = true;

  nativeBuildInputs = [
    pkg-config
  ];

  buildInputs = [
    libusb1
  ];
  
```
