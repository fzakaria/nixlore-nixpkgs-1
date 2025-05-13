From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] telegram-desktop: 5.13.1 -> 5.14.3
Date: Tue, 13 May 2025 23:21:13 +0000
Message-ID: <405944.rc2087760822@nixpkgs.nixlore.dev>
In-Reply-To: <405944.patch.8690847e1c0e@nixpkgs.nixlore.dev>
References: <405944@nixpkgs.nixlore.dev> <405944.patch.8690847e1c0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405944#discussion_r2087760822
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/td/tdlib/package.nix b/pkgs/by-name/td/tdlib/package.nix
> @@ -73,6 +75,11 @@ stdenv.mkDerivation {
>      cmake --build native-build -j $NIX_BUILD_CORES
>    '';
>  
> +  cmakeFlags = [
> +    (lib.cmakeBool "TD_E2E_ONLY" tde2eOnly)
> +    (lib.cmakeBool "TD_INSTALL_STATIC_LIBRARIES" tde2eOnly)

I believe that's not what you really want as you basically disable anything but tdjson for non-tde2e build (i.e. all the native C++ tdlib API gets disabled)
