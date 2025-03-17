From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] turbo: 2.4.2 -> 2.4.5-canary.4
Date: Mon, 17 Mar 2025 23:46:39 +0000
Message-ID: <389948.rc1999866734@nixpkgs.nixlore.dev>
In-Reply-To: <389948.patch.39e1e1c40b78@nixpkgs.nixlore.dev>
References: <389948@nixpkgs.nixlore.dev> <389948.patch.39e1e1c40b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389948#discussion_r1999866734
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turbo-unwrapped/package.nix b/pkgs/by-name/tu/turbo-unwrapped/package.nix
> @@ -63,20 +63,20 @@ rustPlatform.buildRustPackage rec {
>      updateScript = nix-update-script {
>        extraArgs = [
>          "--version-regex"
> -        "'v(\\d+\\.\\d+\\.\\d+)'"
> +        "v(\\d+\\.\\d+\\.\\d+)$"

My only concern is the current selected version doesn't match this regex, so the updater bot could easily downgrade this package prior to the next stable release.
