From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: refactor dependencies more
Date: Fri, 02 May 2025 23:56:36 +0000
Message-ID: <403707.rc2072245010@nixpkgs.nixlore.dev>
In-Reply-To: <403707.patch.e0541f42abde@nixpkgs.nixlore.dev>
References: <403707@nixpkgs.nixlore.dev> <403707.patch.e0541f42abde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403707#discussion_r2072245010
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
> @@ -76,88 +77,100 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        ++ lib.optionals x11Support [
> +          # At least one of them sould be present in X11 sessions for better display detection and faster WM detection.
> +          # The *randr ones provide multi monitor support The libxcb* ones usually have better performance.
> +          libXrandr
> +          libxcb
> +          xorg.libXau
> +          xorg.libXdmcp
> +          xorg.libXext

Not entirely sure what these were added for.
