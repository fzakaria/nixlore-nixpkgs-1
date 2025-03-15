From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] linuxPackages: use pname and version instead of name
Date: Sat, 15 Mar 2025 06:55:39 +0000
Message-ID: <365953.rc1996622715@nixpkgs.nixlore.dev>
In-Reply-To: <365953.rc1920138249@nixpkgs.nixlore.dev>
References: <365953@nixpkgs.nixlore.dev> <365953.rc1920138249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365953#discussion_r1996622715
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/broadcom-sta/default.nix b/pkgs/os-specific/linux/broadcom-sta/default.nix
> @@ -55,7 +55,8 @@ let
>    ];
>  in
>  stdenv.mkDerivation {
> -  name = "broadcom-sta-${version}-${kernel.version}";

One thing I would like to note:

Most of our out of tree drivers rely on their repo's master branch, as in we mostly fetch their latest commit. Having a simple version like `0-unstable-2024-12-05` instead of `0-unstable-2024-12-05-${kernel.version}` helps the automatic updater script (`unstableGitUpdater`).

As our kernel module maintenance is really bad without these scripts, we should look to fix that.
