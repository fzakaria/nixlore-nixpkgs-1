From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wineWowPackages.yabridge: patch for softube ui
Date: Mon, 23 Jun 2025 20:10:53 +0000
Message-ID: <419010.rc2162447994@nixpkgs.nixlore.dev>
In-Reply-To: <419010.patch.c3c07e71df4c@nixpkgs.nixlore.dev>
References: <419010@nixpkgs.nixlore.dev> <419010.patch.c3c07e71df4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419010#discussion_r2162447994
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/sources.nix b/pkgs/applications/emulators/wine/sources.nix
> @@ -202,6 +202,10 @@ rec {
>      patches = [
>        # Also look for root certificates at $NIX_SSL_CERT_FILE
>        ./cert-path.patch
> +      # Patch to fix regression in Wine that prevents Softube plugin UI from displaying.
> +      # More information: https://bugs.winehq.org/show_bug.cgi?id=56935 and https://gitlab.winehq.org/wine/wine/-/merge_requests/6006
> +      # This patch has been merged in later releases of Wine.

Merged patches should instead use `fetchpatch2` (and reference the merged commit), but actually the PR you linked to was closed in favor of the merged https://gitlab.winehq.org/wine/wine/-/merge_requests/2463
