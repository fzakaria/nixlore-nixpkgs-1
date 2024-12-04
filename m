From: "lpzimmermann" <lpzimmermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sweethome3d: fix list of platforms and darwin build
Date: Wed, 04 Dec 2024 14:41:02 +0000
Message-ID: <359837.rc1869665502@nixpkgs.nixlore.dev>
In-Reply-To: <359837.rc1863957971@nixpkgs.nixlore.dev>
References: <359837@nixpkgs.nixlore.dev> <359837.rc1863957971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359837#discussion_r1869665502
X-GitHub-Login: lpzimmermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sweethome3d/default.nix b/pkgs/applications/misc/sweethome3d/default.nix
> @@ -100,7 +99,7 @@ let
>        inherit description;
>        inherit license;
>        maintainers = [ lib.maintainers.edwtjo ];
> -      platforms = lib.platforms.linux;
> +      platforms = jdk.meta.platforms;

@Scrumplex Rewrote it to have explicit list of supported platform. I tested it on `aarch64-darwin`, thus added that as well.
