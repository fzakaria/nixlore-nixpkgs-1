From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orogene: fix build
Date: Sun, 04 May 2025 03:02:45 +0000
Message-ID: <403924.rc2072506252@nixpkgs.nixlore.dev>
In-Reply-To: <403924.patch.81e46d3620a9@nixpkgs.nixlore.dev>
References: <403924@nixpkgs.nixlore.dev> <403924.patch.81e46d3620a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403924#discussion_r2072506252
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orogene/package.nix b/pkgs/by-name/or/orogene/package.nix
> @@ -20,8 +22,17 @@ rustPlatform.buildRustPackage rec {
>      fetchSubmodules = true;
>    };
>  
> +  cargoPatches = [
> +    # Workaround to avoid "error[E0282]"
> +    # ref: https://github.com/orogene/orogene/pull/315
> +    (fetchpatch {

please vendor this patch
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#patches
