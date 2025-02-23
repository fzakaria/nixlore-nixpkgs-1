From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] niri: 25.01 -> 25.02 and refactor
Date: Sun, 23 Feb 2025 04:47:04 +0000
Message-ID: <384183.rc1966669827@nixpkgs.nixlore.dev>
In-Reply-To: <384183.rc1966645291@nixpkgs.nixlore.dev>
References: <384183@nixpkgs.nixlore.dev> <384183.rc1966645291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384183#discussion_r1966669827
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -116,7 +119,7 @@ rustPlatform.buildRustPackage rec {
>    meta = {
>      description = "Scrollable-tiling Wayland compositor";
>      homepage = "https://github.com/YaLTeR/niri";
> -    changelog = "https://github.com/YaLTeR/niri/releases/tag/v${version}";
> +    changelog = "https://github.com/YaLTeR/niri/releases/tag/${finalAttrs.src.tag}";

is `toString` any good if it's null? that will cause an empty interpolation, and point us at [a 404 page](https://github.com/YaLTeR/niri/releases/tag/).?
