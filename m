From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Sat, 04 Oct 2025 13:28:50 +0000
Message-ID: <369574.rc2403974902@nixpkgs.nixlore.dev>
In-Reply-To: <369574.rc2403889844@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev> <369574.rc2403889844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#discussion_r2403974902
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  libXext,
> +  libglvnd,
> +  wayland,
> +  wayland-scanner,
> +  gitUpdater,
> +}:
> +
> +stdenv.mkDerivation rec {

See my rationale in https://github.com/NixOS/nixpkgs/pull/367552#discussion_r1947932180 and https://github.com/NixOS/nixpkgs/pull/367552#discussion_r1947932658. `finalAttrs` vs `rec` here have their own readability/perf/overriding traps tradeoffs, and I still don't think there is a consensus on what should be used.
