From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gittyup: Fix build with GCC 14
Date: Thu, 09 Jan 2025 07:42:55 +0000
Message-ID: <372123.rc1908293555@nixpkgs.nixlore.dev>
In-Reply-To: <372123.patch.4d920907ce66@nixpkgs.nixlore.dev>
References: <372123@nixpkgs.nixlore.dev> <372123.patch.4d920907ce66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372123#discussion_r1908293555
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gittyup/default.nix b/pkgs/applications/version-management/gittyup/default.nix
> @@ -29,29 +29,35 @@ stdenv.mkDerivation rec {
> [...]
>      ninja
>      pkg-config
>      wrapQtAppsHook
>    ];
>  
>    buildInputs =
>      [
> -      cmark

Actually I just checked again. It seems cmark is both required as build tool and regular library. So this needs to stay.
