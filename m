From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] catppuccin-kde: Do not patch install script, and add modified Lightly theme
Date: Tue, 12 Mar 2024 13:45:51 +0000
Message-ID: <294507.rc1521494832@nixpkgs.nixlore.dev>
In-Reply-To: <294507.patch.b323efd04330@nixpkgs.nixlore.dev>
References: <294507@nixpkgs.nixlore.dev> <294507.patch.b323efd04330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294507#discussion_r1521494832
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-kde/default.nix b/pkgs/data/themes/catppuccin-kde/default.nix
> @@ -30,25 +61,54 @@ stdenvNoCC.mkDerivation rec {
> [...]
> -  patches = [
> -    (fetchpatch {
> -      url = "https://github.com/michaelBelsanti/catppuccin-kde/commit/81a8edb3c24bd6af896c92b5051e09af97d69c51.patch";
> -      hash = "sha256-cb4/dQ52T+H8UqXEgExblmnMfxwO0Y1BrjMCay/EAkI=";
> +  nativeBuildInputs = [
> +    unzip
> +
> +    # Stub out tools for interactivity.

I think a lot of these "stubs" in the script should be unnecessary once upstream fixes catppuccin/kde#56, since really, it shouldn't assume we're running all of them in an interactive environment, with internet access and KDE packaging tooling support. For now I think we can keep them here but mark that it is only temporary before catppuccin/kde#56 is fixed
