From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vintagestory: modernize
Date: Wed, 12 Nov 2025 16:27:37 +0000
Message-ID: <420002.rc2518986721@nixpkgs.nixlore.dev>
In-Reply-To: <420002.rc2507648984@nixpkgs.nixlore.dev>
References: <420002@nixpkgs.nixlore.dev> <420002.rc2507648984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420002#discussion_r2518986721
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
> @@ -33,15 +28,10 @@ stdenv.mkDerivation rec {
>      copyDesktopItems
>    ];
>  
> -  runtimeLibs = lib.makeLibraryPath (
> +  env.runtimeLibs = lib.makeLibraryPath (

Hm, I thought it was more clear that way that it isn't an argument to `mkDerivation`, but rather passed through as an environment variable. But I guess you have more knowledge about `__structuredAttrs = true` than me... I copied over your suggestions. thanks
