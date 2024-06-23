From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuba: 0.7.2 -> 0.8.1
Date: Sun, 23 Jun 2024 02:38:32 +0000
Message-ID: <321736.rc1649852501@nixpkgs.nixlore.dev>
In-Reply-To: <321736.patch.0506fb140b8b@nixpkgs.nixlore.dev>
References: <321736@nixpkgs.nixlore.dev> <321736.patch.0506fb140b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321736#discussion_r1649852501
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tuba/default.nix b/pkgs/applications/misc/tuba/default.nix
> @@ -67,20 +70,26 @@ stdenv.mkDerivation rec {
>      gst-plugins-base
>      (gst-plugins-good.override { gtkSupport = true; })
>      gst-plugins-bad
> -  ]);
> +  ]) ++ lib.optionals clapperSupport [

If possible, please add a warning that some stuff might be broken. I worked with Rafostar on this and some bug fixes have not made it into a Clapper release yet

Most critical being this one: https://github.com/GeopJr/Tuba/pull/931#issuecomment-2170028583 which will leave Tuba frozen when closing a video.
