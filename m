From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Thu, 21 Nov 2024 05:43:32 +0000
Message-ID: <331011.rc1851392761@nixpkgs.nixlore.dev>
In-Reply-To: <331011.rc1851292206@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.rc1851292206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1851392761
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
> @@ -1,40 +1,80 @@
> [...]
> +    ++ lib.optionals (lib.versions.majorMinor finalAttrs.version == "0.9") [
> +      # Fix index out of bounds reading RPATH (cherry-picked from 0.10-dev)
> +      ./patches/0.9-read-dynstr-at-rpath-offset.patch
> +      # Fix build on macOS 13 (cherry-picked from 0.10-dev)
> +      ./patches/0.9-bump-macos-supported-version.patch
> +    ]
> +    ++
> +      lib.optional (lib.versions.majorMinor finalAttrs.version == "0.19")

Fixed
