From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] meshlab{,-unstable}: add darwin support
Date: Thu, 07 Aug 2025 09:56:59 +0000
Message-ID: <396295.rc2259770714@nixpkgs.nixlore.dev>
In-Reply-To: <396295.patch.831e9edf99bf@nixpkgs.nixlore.dev>
References: <396295@nixpkgs.nixlore.dev> <396295.patch.831e9edf99bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396295#discussion_r2259770714
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meshlab/package.nix b/pkgs/by-name/me/meshlab/package.nix
> @@ -64,20 +91,16 @@ stdenv.mkDerivation rec {
> [...]
> -  nativeBuildInputs = [
> -    cmake
> -    libsForQt5.wrapQtAppsHook
> -  ];
> -
> -  preConfigure = ''
> -    substituteAll ${./meshlab.desktop} resources/linux/meshlab.desktop
> +  patchPhase = ''

This should also be postPatch
