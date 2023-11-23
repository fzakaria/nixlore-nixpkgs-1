From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {wlroots_0_17, tinywl, dwl, waybox, wio}: update
Date: Thu, 23 Nov 2023 12:55:32 +0000
Message-ID: <269359.rc1403354561@nixpkgs.nixlore.dev>
In-Reply-To: <269359.patch.88f84ef1b208@nixpkgs.nixlore.dev>
References: <269359@nixpkgs.nixlore.dev> <269359.patch.88f84ef1b208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269359#discussion_r1403354561
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/tinywl/default.nix b/pkgs/applications/window-managers/tinywl/default.nix
> @@ -4,25 +4,29 @@
> [...]
>    nativeBuildInputs = [ pkg-config wayland-scanner ];
>    buildInputs = [ libxkbcommon pixman udev wayland wayland-protocols wlroots ];
>  
> +  buildPhase = ''
> +    runHook preBuild
> +    make -C tinywl
> +    runHook postBuild
> +  '';

buildTarget should be used instead
