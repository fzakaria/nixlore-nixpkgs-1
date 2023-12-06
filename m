From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimix-cursors: init at 2021-09-18
Date: Wed, 06 Dec 2023 23:41:17 +0000
Message-ID: <266094.rc1418119011@nixpkgs.nixlore.dev>
In-Reply-To: <266094.patch.63dce721985f@nixpkgs.nixlore.dev>
References: <266094@nixpkgs.nixlore.dev> <266094.patch.63dce721985f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266094#discussion_r1418119011
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vimix-cursors/package.nix b/pkgs/by-name/vi/vimix-cursors/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +, xcursorgen
> +}:
> +let
> +  py = python3.withPackages (ps: with ps; [ cairosvg ]);
> +in
> +stdenvNoCC.mkDerivation {
> +  pname = "vimix-cursors";
> +  version = "unstable-2021-09-18";

Creating unstable releases for packages that take a long time between releases is fine, but the convention seems to be to prefix the unstable version with the last released version: https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-naming

The last version was [`2020-02-24`](https://github.com/vinceliuice/Vimix-cursors/releases/tag/2020-02-24), so I believe this version tag should be `2020-02-24-unstable-2021-09-18`

The commit message should also be updated to reflect this
