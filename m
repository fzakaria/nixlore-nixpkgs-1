From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sword: fix crossbuild
Date: Thu, 24 Oct 2024 18:33:52 +0000
Message-ID: <350817.rc1815538963@nixpkgs.nixlore.dev>
In-Reply-To: <350817.rc1814557900@nixpkgs.nixlore.dev>
References: <350817@nixpkgs.nixlore.dev> <350817.rc1814557900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350817#discussion_r1815538963
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sword/package.nix b/pkgs/by-name/sw/sword/package.nix
> @@ -17,12 +24,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    curl
> -  ];
> +  nativeBuildInputs =
> +    [
> +      pkg-config
> +    ]
> +    ++ (lib.optionals isWindows [
> +      cmake

So in the future the idea is to support Autotools for Windows instead of Cmake for Unix?
