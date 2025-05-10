From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] udev: select by config.withSystemd
Date: Sat, 10 May 2025 19:18:43 +0000
Message-ID: <405551.rc2083272997@nixpkgs.nixlore.dev>
In-Reply-To: <405551.patch.d882504d0acf@nixpkgs.nixlore.dev>
References: <405551@nixpkgs.nixlore.dev> <405551.patch.d882504d0acf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405551#discussion_r2083272997
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umockdev/package.nix b/pkgs/by-name/um/umockdev/package.nix
> @@ -65,11 +74,11 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [
>      glib
> -    systemdMinimal
> +    udev'

`buildInputs` should probably just get `udev` regardless of whether it's the systemd implementation or not. It only needs `systemdMinimal` for the check phase, and only for `udevadm`, so `systemdMinimal` shouldn't be in `buildInputs`. Plain `udev` should be. `systemdMinimal` should be in `nativeCheckInputs` instead.
