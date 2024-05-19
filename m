From: "xytovl" <xytovl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wivrn: init at 0.15
Date: Sun, 19 May 2024 21:52:59 +0000
Message-ID: <299830.rc1606108679@nixpkgs.nixlore.dev>
In-Reply-To: <299830@nixpkgs.nixlore.dev>
References: <299830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299830#discussion_r1606108679
X-GitHub-Login: xytovl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +    cudaPackages.cudatoolkit
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "WIVRN_BUILD_CLIENT" false)
> +    (lib.cmakeBool "WIVRN_USE_VAAPI" true)
> +    (lib.cmakeBool "WIVRN_USE_X264" true)
> +    (lib.cmakeBool "WIVRN_USE_NVENC" cudaSupport)

There are a few "automatic" options that should be set manually:
`WIVRN_USE_SYSTEM_BOOST` requires boost 1.75 for server, 1.84 for Wireshark plugin
`WIVRN_USE_SYSTEMD` for pretty hostname and to use a safer codepath when using monado
`WIVRN_USE_PIPEWIRE` / `WIVRN_USE_PULSEAUDIO` for audio backends
