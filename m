From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{13,14,15,16,17,18,git}: commonify the default.nix
Date: Sun, 07 Jul 2024 13:47:55 +0000
Message-ID: <325175.rc1667698538@nixpkgs.nixlore.dev>
In-Reply-To: <325175.rc1667669837@nixpkgs.nixlore.dev>
References: <325175@nixpkgs.nixlore.dev> <325175.rc1667669837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325175#discussion_r1667698538
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +      gitRelease = {
> +        version = "19.0.0-git";
> +        rev = "9b9405621bcc55b74d2177c960c21f62cc95e6fd";
> +        rev-version = "19.0.0-unstable-2024-06-30";
> +        sha256 = "sha256-Tlk+caav7e7H6bha8YQyOl+x2iNk9iH7xKpHQkWQyJ4=";
> +      };
> +    }
> +  ];

That is already accounted for in my suggested code block, `"13.0.1".officialRelease.sha256` expands to `"13.0.1" = { officialRelease = { sha256 = ... }; }` such that the only missing attribute is the version, which we reinject via `mapAttrs'` in `mkPackage (args // { inherit version; }` so that it reads `officialRelease = { version = ..., sha256 = ...}`. Then the last one is `.gitRelease`.
