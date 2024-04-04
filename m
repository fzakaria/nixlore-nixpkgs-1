From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] power-profiles-daemon: 0.20 -> 0.21
Date: Thu, 04 Apr 2024 07:55:27 +0000
Message-ID: <301466.rc1551112313@nixpkgs.nixlore.dev>
In-Reply-To: <301466.patch.ba0f5fd90809@nixpkgs.nixlore.dev>
References: <301466@nixpkgs.nixlore.dev> <301466.patch.ba0f5fd90809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301466#discussion_r1551112313
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/power-profiles-daemon/default.nix b/pkgs/os-specific/linux/power-profiles-daemon/default.nix
> @@ -53,12 +54,16 @@ stdenv.mkDerivation rec {
> [...]
> +      shtab
>      ]))
>    ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
>      mesonEmulatorHook
>    ];
>  
>    buildInputs = [
> +    bash-completion

Looks like zsh completion path needs to be explicitly provided: https://gitlab.freedesktop.org/upower/power-profiles-daemon/-/compare/0.20...0.21#0cc1139e3347f573ae1feee5b73dbc8a8a21fcfa_68_82
