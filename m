From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubpm: 1.10.0 -> 1.12.0
Date: Sat, 18 Oct 2025 01:05:10 +0000
Message-ID: <395973.rc2441496170@nixpkgs.nixlore.dev>
In-Reply-To: <395973.rc2441494657@nixpkgs.nixlore.dev>
References: <395973@nixpkgs.nixlore.dev> <395973.rc2441494657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395973#discussion_r2441496170
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ubpm/default.nix b/pkgs/applications/misc/ubpm/default.nix
> @@ -10,28 +10,22 @@
> [...]
>    src = fetchFromGitea {
>      domain = "codeberg.org";
>      owner = "LazyT";
>      repo = "ubpm";
>      rev = finalAttrs.version;
> -    hash = "sha256-BUUn1WyLT7nm4I+2SpO1ZtIf8isGDy8Za15SiO7sXL8=";
> +    hash = "sha256-XymrRkN7dBc0174D3wigRj682kI4SQNy+d7TCuGcRbE=";
>    };

Enable `fetchSubmodules` because upstream switched from directly vendoring `hidapi` to using it as a Git `submodule` in this [commit](https://codeberg.org/LazyT/ubpm/commit/ff5fb04572584f22c7ca79cc9836d43c620aea99). This change was introduced after version 1.10.0, as shown in the [change log](https://codeberg.org/LazyT/ubpm/compare/1.10.0...master).
