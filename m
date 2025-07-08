From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ExpressVPN 3.52.0.2 -> 5.0.1.11498
Date: Tue, 08 Jul 2025 08:05:11 +0000
Message-ID: <392292.rc2191784442@nixpkgs.nixlore.dev>
In-Reply-To: <392292.r2996444617@nixpkgs.nixlore.dev>
References: <392292@nixpkgs.nixlore.dev> <392292.r2996444617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392292#discussion_r2191784442
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/expressvpn/package.nix b/pkgs/by-name/ex/expressvpn/package.nix
> @@ -1,115 +1,178 @@
> [...]
> -  ];
> +  # Determine architecture directory based on system
> +  archDir = if stdenvNoCC.hostPlatform.system == "x86_64-linux" then "x64" else "arm64";
>  
> -  expressvpnBase = stdenvNoCC.mkDerivation {
> -    inherit pname version;
> +  # Base derivation to extract and place the unpatched ExpressVPN files
> +  expressvpnBase = stdenvNoCC.mkDerivation rec {

Using `mkDerivation (finalAttrs: {` is more favorable than `mkDerivation rec {`, should you need it. However  I think here we can write without `rec`.
