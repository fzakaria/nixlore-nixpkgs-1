From: "m04f" <m04f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lm4flash: init at 0.1.3
Date: Wed, 01 Jan 2025 13:57:06 +0000
Message-ID: <369386.rc1900403671@nixpkgs.nixlore.dev>
In-Reply-To: <369386.rc1899658421@nixpkgs.nixlore.dev>
References: <369386@nixpkgs.nixlore.dev> <369386.rc1899658421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369386#discussion_r1900403671
X-GitHub-Login: m04f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lm4flash/package.nix b/pkgs/by-name/lm/lm4flash/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  version = "0.1.3";
> +  src = fetchFromGitHub {
> +    owner = "utzig";
> +    repo = "lm4tools";
> +    rev = "v${version}";
> +    hash = "sha256-ZjuCH/XjQEgg6KHAvb95/BkAy+C2OdbtBb/i6K30+uo=";
> +  };
> +  sourceRoot = "${src.name}/lm4flash";

I do not think I would package it, If someone wants to connect the board to gdb he would typically use [openocd](https://openocd.org/) which is
- actively maintained
- packaged by nix
- supports semi-hosting
- work (almost) out-of-the-box with the launchpad
