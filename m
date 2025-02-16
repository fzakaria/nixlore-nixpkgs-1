From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ares: 141 -> 143, switch to CMake build system
Date: Sun, 16 Feb 2025 17:34:27 +0000
Message-ID: <379702.rc1957376253@nixpkgs.nixlore.dev>
In-Reply-To: <379702.patch.f045d50d4e3b@nixpkgs.nixlore.dev>
References: <379702@nixpkgs.nixlore.dev> <379702.patch.f045d50d4e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379702#discussion_r1957376253
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libretro-shaders-slang/package.nix b/pkgs/by-name/li/libretro-shaders-slang/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "slang-shaders";
> +    rev = "130f589cd5a2f3e5df1d6607b82b6771bc8b8446";
> +    hash = "sha256-ig+cE6MZNeY1Rx6ciSvLuxU0UyLPQLP5c5+lKpq4skA=";
> +  };
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +  installFlags = "PREFIX=$(out)";

This works, but only if there is no variable `out` in the Makefile. Otherwise the make variable will be preferred over the environment variable.
