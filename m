From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdenlive: Use ffmpeg-full for mlt
Date: Thu, 07 Dec 2023 12:54:37 +0000
Message-ID: <272656.rc1418921858@nixpkgs.nixlore.dev>
In-Reply-To: <272656.patch.034ea1399f23@nixpkgs.nixlore.dev>
References: <272656@nixpkgs.nixlore.dev> <272656.patch.034ea1399f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272656#discussion_r1418921858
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

Would it be better to leave this called `mlt` and then pass the different argument when calling this package? This way users can easily avoid this override if they want something more minimal.
