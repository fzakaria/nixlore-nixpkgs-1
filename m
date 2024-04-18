From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mednafen refactors
Date: Thu, 18 Apr 2024 15:16:19 +0000
Message-ID: <304942.rc1570957176@nixpkgs.nixlore.dev>
In-Reply-To: <304942.patch.78fddb998897@nixpkgs.nixlore.dev>
References: <304942@nixpkgs.nixlore.dev> <304942.patch.78fddb998897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304942#discussion_r1570957176
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mednafen/package.nix b/pkgs/by-name/me/mednafen/package.nix
> @@ -1,33 +1,39 @@
> [...]
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "mednafen";
>    version = "1.29.0";
>  
>    src = fetchurl {
> -    url = "https://mednafen.github.io/releases/files/${pname}-${version}.tar.xz";
> +    url = "https://mednafen.github.io/releases/files/mednafen-${finalAttrs.version}.tar.xz";

Why remove `${pname}` and replace it with the literal package name?
