From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernelshark: 2.2.1 -> 2.3.1
Date: Sun, 26 May 2024 12:45:21 +0000
Message-ID: <290920.rc1615185208@nixpkgs.nixlore.dev>
In-Reply-To: <290920.rc1615148520@nixpkgs.nixlore.dev>
References: <290920@nixpkgs.nixlore.dev> <290920.rc1615148520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290920#discussion_r1615185208
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trace-cmd/kernelshark.nix b/pkgs/os-specific/linux/trace-cmd/kernelshark.nix
> @@ -1,22 +1,22 @@
> [...]
>  
>    outputs = [ "out" ];
>  
> -  nativeBuildInputs = [ pkg-config cmake ];
> +  nativeBuildInputs = [ pkg-config cmake wrapQtAppsHook ];
>  
> -  buildInputs = [ qtbase json_c mesa_glu freeglut libtraceevent libtracefs trace-cmd ];
> +  buildInputs = [ qtbase qtscxml json_c mesa_glu freeglut libtraceevent libtracefs trace-cmd ];

Some more background on this:

- Qt 5's `wrapQtAppsHook` has `qtwayland` as a propagatedBuildInput for Linux packages. https://github.com/NixOS/nixpkgs/blob/880dae48fbbad1164f82e51879e83e96e90d7d24/pkgs/development/libraries/qt-5/5.15/default.nix#L371-L376
- Qt 6's `wrapQtAppsHook` does **not** propagate `qtwayland` (nor `qtbase`) anymore, which is why you need to add it to `buildInputs` yourself, if it's a GUI application that supports Wayland. https://github.com/NixOS/nixpkgs/blob/880dae48fbbad1164f82e51879e83e96e90d7d24/pkgs/development/libraries/qt-6/default.nix#L180-L186

IIRC, the reasoning for the change of `propagatedBuildInputs` was that Qt CLI apps shouldn't pull in Wayland.
