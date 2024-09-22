From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: Don't propagate $TZDIR into sandbox
Date: Sun, 22 Sep 2024 15:16:35 +0000
Message-ID: <343704.rc1770576710@nixpkgs.nixlore.dev>
In-Reply-To: <343704.rc1770557366@nixpkgs.nixlore.dev>
References: <343704@nixpkgs.nixlore.dev> <343704.rc1770557366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343704#discussion_r1770576710
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
> @@ -122,21 +121,6 @@ stdenv.mkDerivation (finalAttrs: {
>      # https://github.com/NixOS/nixpkgs/issues/119433
>      ./fix-fonts-icons.patch
>  
> -    # TODO: Remove when updating to 1.16

Do you have flatpak from Nixpkgs with https://github.com/NixOS/nixpkgs/commit/801d1d4450f84070259c92f6bc292fe8e878bda3? It was only just merged.

Also not sure if `flatpak run --env` is the right flag – I would expect it to pass the environment variable to the guest, whereas Flatpak bind mounds tzdata based on `TZDIR` from the host.
