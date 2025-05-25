From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: use unstable version instead of 1.9.4 (broken build)
Date: Sun, 25 May 2025 13:37:53 +0000
Message-ID: <410796.rc2106205244@nixpkgs.nixlore.dev>
In-Reply-To: <410796.rc2106204469@nixpkgs.nixlore.dev>
References: <410796@nixpkgs.nixlore.dev> <410796.rc2106204469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410796#discussion_r2106205244
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
> @@ -13,18 +13,28 @@
> [...]
> +  videoThumbnailSupport ? false, # you have to have rangerGit enabled
> +  ffmpegthumbnailer,
>  }:
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "ranger";
> -  version = "1.9.4";
> +  version = if rangerGit then "master" else "1.9.4"; # master as of 2025/05/25

Furthermore, do you think this change is really suitable for inclusion in Nixpkgs?
