From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] grafanaPlugins: fix update script/add some interesting data source plugins
Date: Wed, 14 Feb 2024 17:42:46 +0000
Message-ID: <288642.rc1489849654@nixpkgs.nixlore.dev>
In-Reply-To: <288642.rc1489713362@nixpkgs.nixlore.dev>
References: <288642@nixpkgs.nixlore.dev> <288642.rc1489713362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288642#discussion_r1489849654
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/update-source-version b/pkgs/common-updater/scripts/update-source-version
> @@ -165,7 +165,7 @@ else
>      die "Couldn't figure out where out where to patch in new version in '$attr'!"
>  fi
>  
> -if [[ "$oldHash" =~ ^(sha256|sha512)[:-] ]]; then
> +if [[ "$oldHash" =~ ^(sha256|sha512|md5)[:-] ]]; then

Fixed. I realized that although having `update-source-version` download the file to hash does not work, I can do the same just fine in the grafana's update script myself.
