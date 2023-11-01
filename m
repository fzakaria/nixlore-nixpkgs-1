From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-lib: fix building of empty unit files
Date: Wed, 01 Nov 2023 23:46:53 +0000
Message-ID: <264811.rc1379435662@nixpkgs.nixlore.dev>
In-Reply-To: <264811.patch.6c7ad5e73242@nixpkgs.nixlore.dev>
References: <264811@nixpkgs.nixlore.dev> <264811.patch.6c7ad5e73242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264811#discussion_r1379435662
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -20,7 +20,10 @@ in rec {
>        pkgs.runCommand "unit-${mkPathSafeName name}"
>          { preferLocalBuild = true;
>            allowSubstitutes = false;
> -          inherit (unit) text;
> +          # unit.text can be null. But variables that are null listed in
> +          # passAsFile are ignored by nix, resulting in no file being created,
> +          # making the mv operation fail.
> +          text = unit.text ? "";

Unless I am missing something obvious here, `?` is not a nullish coalescing operator (like `??` in JavaScript), but it is the "has attribute" operator. This would check if the attribute `""` is in `unit.text`, which will always return false.
