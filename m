From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vtk: 9.2.6 -> 9.4.2
Date: Thu, 22 May 2025 11:00:54 +0000
Message-ID: <407910.rc2102277876@nixpkgs.nixlore.dev>
In-Reply-To: <407910.rc2102274321@nixpkgs.nixlore.dev>
References: <407910@nixpkgs.nixlore.dev> <407910.rc2102274321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407910#discussion_r2102277876
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headlessDisplayHook/headless-display-hook.sh b/pkgs/by-name/he/headlessDisplayHook/headless-display-hook.sh
> @@ -0,0 +1,11 @@
> [...]
> +setupHeadlessDisplay() {
> +  export FONTCONFIG_FILE=@fontconfig_file@
> +  export XDG_RUNTIME_DIR=$(mktemp -d)
> +  export XDG_CACHE_HOME=$(mktemp -d)
> +  export LD_LIBRARY_PATH="@ld_library_path@:${LD_LIBRARY_PATH:-}"
> +  mkdir -p /tmp/.X11-unix
> +  weston --backend=headless-backend.so --xwayland --idle-time=0 >/dev/null &
> +  export DISPLAY=:0

I've also implemented a headlessDisplayHook with xvfb backend, however, xvfb will fail more tests in python3Packages.pyvistaqt than weston due to lack of opengl support.
