From: "j-brn" <j-brn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] looking-glass-client: B6 -> B7-rc1
Date: Tue, 12 Mar 2024 12:05:43 +0000
Message-ID: <295287.rc1521346437@nixpkgs.nixlore.dev>
In-Reply-To: <295287.patch.7e409bb2f28b@nixpkgs.nixlore.dev>
References: <295287@nixpkgs.nixlore.dev> <295287.patch.7e409bb2f28b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295287#discussion_r1521346437
X-GitHub-Login: j-brn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/looking-glass-client/default.nix b/pkgs/applications/virtualization/looking-glass-client/default.nix
> @@ -43,35 +45,35 @@ let
> [...]
> -    ++ lib.optional (!waylandSupport) "-DENABLE_WAYLAND=no"
> -    ++ lib.optional (!pulseSupport) "-DENABLE_PULSEAUDIO=no"
> -    ++ lib.optional (!pipewireSupport) "-DENABLE_PIPEWIRE=no";
> -
> +    ++ lib.optionals (!openGLSupport) [ "-DENABLE_OPENGL=no" ]
> +    ++ lib.optionals (!xorgSupport) [ "-DENABLE_X11=no" ]
> +    ++ lib.optionals (!waylandSupport) [ "-DENABLE_WAYLAND=no" ]
> +    ++ lib.optionals (waylandSupport) [ "-DENABLE_WAYLAND=yes" ]

This is necessary because of an upstream bug in the cmake setup. Will be fixed in upstream soon.
