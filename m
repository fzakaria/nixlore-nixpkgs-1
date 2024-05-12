From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dronecan-gui-tool: init at 1.2.28-unstable-2025-06-17
Date: Sun, 12 May 2024 19:50:13 +0000
Message-ID: <310975.rc1597703573@nixpkgs.nixlore.dev>
In-Reply-To: <310975.patch.450bd294f993@nixpkgs.nixlore.dev>
References: <310975@nixpkgs.nixlore.dev> <310975.patch.450bd294f993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310975#discussion_r1597703573
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dronecan-gui-tool/package.nix b/pkgs/by-name/dr/dronecan-gui-tool/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  };
> +
> +  build-system = with python3Packages; [
> +    install-freedesktop
> +    setuptools-git
> +    wheel
> +    libsForQt5.wrapQtAppsHook
> +    imagemagick

Please don't mix `with python3Packages;` and regular packages. Put these in `nativeBuildInputs`.
