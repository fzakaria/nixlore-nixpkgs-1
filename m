From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv-gtk: init
Date: Sun, 21 Sep 2025 00:22:22 +0000
Message-ID: <363459.rc2365879215@nixpkgs.nixlore.dev>
In-Reply-To: <363459.patch.b7d042a21e45@nixpkgs.nixlore.dev>
References: <363459@nixpkgs.nixlore.dev> <363459.patch.b7d042a21e45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363459#discussion_r2365879215
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10398,6 +10398,12 @@ with pkgs;
>  
>    opencv = opencv4;
>  
> +  opencv-gtk = (opencv.override {
> +    enableGtk3 = true;
> +  }).overrideAttrs (finalAttrs: {
> +    meta.platforms = lib.subtractLists lib.platforms.darwin finalAttrs.meta.platforms;

Maybe a better way to handle this is to write `platforms = if enableGtk3 then lib.platforms.linux else lib.platforms.unix;` or `broken = enableGtk3 && stdenv.hostPlatform.isDarwin;` (definitely not comprehensive enough, but you get the idea) in `opencv4`.
