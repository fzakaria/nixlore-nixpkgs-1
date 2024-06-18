From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nekoray: macos support
Date: Tue, 18 Jun 2024 10:17:43 +0000
Message-ID: <319825.rc1644210044@nixpkgs.nixlore.dev>
In-Reply-To: <319825.patch.f206ae9ad255@nixpkgs.nixlore.dev>
References: <319825@nixpkgs.nixlore.dev> <319825.patch.f206ae9ad255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319825#discussion_r1644210044
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nekoray/package.nix b/pkgs/by-name/ne/nekoray/package.nix
> @@ -110,22 +111,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -    install -Dm644 "$src/res/public/nekoray.png" "$out/share/icons/hicolor/256x256/apps/nekoray.png"
> -
>      runHook postInstall
>    '';
>  
> -  desktopItems = [
> +  desktopItems = lib.optionals stdenv.isLinux [

It's `copyDesktopItems` in `nativeBuildInputs` which should be conditional, not this.
