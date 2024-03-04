From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] persepolis: 3.2.0 -> 4.0.1
Date: Mon, 04 Mar 2024 21:37:04 +0000
Message-ID: <292837.rc1511830811@nixpkgs.nixlore.dev>
In-Reply-To: <292837.patch.1e04dc2a54cb@nixpkgs.nixlore.dev>
References: <292837@nixpkgs.nixlore.dev> <292837.patch.1e04dc2a54cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292837#discussion_r1511830811
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/persepolis/default.nix b/pkgs/tools/networking/persepolis/default.nix
> @@ -18,33 +18,26 @@
> [...]
> -  # Replace abandoned youtube-dl with maintained fork yt-dlp. Fixes https://github.com/persepolisdm/persepolis/issues/930,
> -  # can be removed if that issue is fixed and/or https://github.com/persepolisdm/persepolis/pull/936 is merged
> -  ''
> -    substituteInPlace setup.py ./persepolis/scripts/video_finder_addlink.py --replace \
> -        "import youtube_dl" "import yt_dlp as youtube_dl"
>    '';
>  
>    patches = lib.optionals stdenv.isDarwin [

Can't we apply them even on linux so that linux users do not break them when updating the package?
