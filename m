From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.rtl8852bu: unstable-2024-05-25 -> unstable-2025-05-18; unbreak
Date: Mon, 09 Jun 2025 07:16:17 +0000
Message-ID: <410551.rc2135180181@nixpkgs.nixlore.dev>
In-Reply-To: <410551.patch.623aad6e2338@nixpkgs.nixlore.dev>
References: <410551@nixpkgs.nixlore.dev> <410551.patch.623aad6e2338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410551#discussion_r2135180181
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8852bu/default.nix b/pkgs/os-specific/linux/rtl8852bu/default.nix
> @@ -56,11 +58,14 @@ stdenv.mkDerivation rec {
> [...]
>      description = "Driver for Realtek rtl8852bu and rtl8832bu chipsets, provides the 8852bu mod";
> -    homepage = "https://github.com/morrownr/rtl8852bu";
> -    license = licenses.gpl2Only;
> -    platforms = platforms.linux;
> -    maintainers = with maintainers; [ lonyelon ];
> +    homepage = "https://github.com/morrownr/rtl8852bu-20240418";
> +    license = lib.licenses.gpl2Only;
> +    platforms = lib.platforms.linux;

I think we're gonna need to do the same as in https://github.com/NixOS/nixpkgs/pull/410672/commits/79c1cf6a24aeea4d8195263035961c1d23627ebb
