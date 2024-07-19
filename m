From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xev{d,e}: Fix darwin build
Date: Fri, 19 Jul 2024 20:15:35 +0000
Message-ID: <328422.rc1684934155@nixpkgs.nixlore.dev>
In-Reply-To: <328422.rc1684299419@nixpkgs.nixlore.dev>
References: <328422@nixpkgs.nixlore.dev> <328422.rc1684299419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328422#discussion_r1684934155
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xeve/package.nix b/pkgs/by-name/xe/xeve/package.nix
> @@ -17,18 +17,33 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  cmakeFlags = let inherit (lib) cmakeBool cmakeFeature optional;
> +                   inherit (stdenv.hostPlatform) isAarch64 isDarwin;
> +                in optional isAarch64 (cmakeBool "ARM" true)
> +                ++ optional isDarwin
> +                            (cmakeFeature "CMAKE_SYSTEM_NAME" "Darwin");

It's an existing pattern in Nixpkgs, the systemd stuff in nixos/modules makes heavy use of it.
It's just as explicit as fully qualified names and it makes the code more readable IMO so I'd prefer not to change this.
