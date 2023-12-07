From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdenlive: Use ffmpeg-full for mlt
Date: Thu, 07 Dec 2023 12:55:30 +0000
Message-ID: <272656.rc1418923054@nixpkgs.nixlore.dev>
In-Reply-To: <272656.patch.034ea1399f23@nixpkgs.nixlore.dev>
References: <272656@nixpkgs.nixlore.dev> <272656.patch.034ea1399f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272656#discussion_r1418923054
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kdenlive/default.nix b/pkgs/applications/kde/kdenlive/default.nix
> @@ -36,6 +36,11 @@
>  , wrapGAppsHook
>  }:
>  
> +let
> +  mlt-full = mlt.override {
> +    ffmpeg = ffmpeg-full;

I wonder if it would be best just to update `mlt` to use this by default. There are only a few programs that use it and most are video editors. Presumably it would be a pretty small increase in closure size and a nice feature.

I couldn't actually test if shotcut or flowblade would use the extra features because they crashed on me, but presumably they eventually will.
