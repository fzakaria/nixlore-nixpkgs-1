From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-lib: fix building of empty unit files
Date: Thu, 02 Nov 2023 00:31:14 +0000
Message-ID: <264811.rc1379458027@nixpkgs.nixlore.dev>
In-Reply-To: <264811.rc1379435662@nixpkgs.nixlore.dev>
References: <264811@nixpkgs.nixlore.dev> <264811.rc1379435662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264811#discussion_r1379458027
X-GitHub-Login: emilylange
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

Thanks! Very good catch!

I somehow managed to completely look over that -- embarrassing.

I must have thought of default attribute values in function declarations or `or`.
But those two wouldn't work here anyway, because `text` is set, even if its value is `null`.

Oh well...

I should go to bed now, brain no longer work-y work-y 🫠
